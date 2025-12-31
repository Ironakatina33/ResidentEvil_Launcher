import sys, os, json, subprocess
from PySide6.QtWidgets import QApplication, QFileDialog
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtCore import QUrl, QObject, Slot

CONFIG_FILE = "game_paths.json"

# ------------------ LISTE DES JEUX ------------------ #
GAMES = [
    # Canon
    {
        "title": "Resident Evil 0 HD Remaster",
        "appid": 339340,
        "year": 2016,
        "category": "Canon",
        "trailerId": "7a-eWRxgN2M",
    },
    {
        "title": "Resident Evil HD Remaster",
        "appid": 304240,
        "year": 2015,
        "category": "Canon",
        "trailerId": "liY5kM_L-qE",
    },
    {
        "title": "Resident Evil 2 (Remake)",
        "appid": 883710,
        "year": 2019,
        "category": "Canon",
        "trailerId": "u3wS-Q2KBpk",
    },
    {
        "title": "Resident Evil 3 (Remake)",
        "appid": 952060,
        "year": 2020,
        "category": "Canon",
        "trailerId": "32LSdT0dqxc",
    },
    {
        "title": "Resident Evil 4 (Remake)",
        "appid": 2050650,
        "year": 2023,
        "category": "Canon",
        "trailerId": "Id-Ndm7CrKg",
    },
    {
        "title": "Resident Evil 5",
        "appid": 21690,
        "year": 2009,
        "category": "Canon",
        "trailerId": "bFvoaii9s58",
    },
    {
        "title": "Resident Evil 6",
        "appid": 221040,
        "year": 2012,
        "category": "Canon",
        "trailerId": "8SlRZp-n0-8",
    },
    {
        "title": "Resident Evil 7: Biohazard",
        "appid": 418370,
        "year": 2017,
        "category": "Canon",
        "trailerId": "RkBYp5WcGR0",
    },
    {
        "title": "Resident Evil Village",
        "appid": 1196590,
        "year": 2021,
        "category": "Canon",
        "trailerId": "Qge5m24CqQY",
    },

    # Spin-offs
    {
        "title": "Resident Evil Revelations",
        "appid": 222480,
        "year": 2013,
        "category": "Spin-off",
        "trailerId": "sqXpgRrDn7I",
    },
    {
        "title": "Resident Evil Revelations 2",
        "appid": 287290,
        "year": 2015,
        "category": "Spin-off",
        "trailerId": "Yt9FSLG9pDY",
    },
    {
        "title": "Resident Evil: Operation Raccoon City",
        "appid": 209100,
        "year": 2012,
        "category": "Spin-off",
        "trailerId": "2SnkpG-PH0A",
    },
    {
        "title": "Umbrella Corps",
        "appid": 390340,
        "year": 2016,
        "category": "Spin-off",
        "trailerId": "iNcGJY2bS_U",
    },
]


def load_config():
    if not os.path.exists(CONFIG_FILE):
        return {}
    try:
        with open(CONFIG_FILE, "r", encoding="utf-8") as f:
            data = json.load(f)
            return data if isinstance(data, dict) else {}
    except Exception:
        return {}


def save_config(cfg):
    try:
        with open(CONFIG_FILE, "w", encoding="utf-8") as f:
            json.dump(cfg, f, indent=4, ensure_ascii=False)
    except Exception as e:
        print("Erreur sauvegarde config :", e)


class Backend(QObject):
    def __init__(self):
        super().__init__()
        self.cfg = load_config()  # {appid: {"exe": "..."}} 

    def _ensure_entry(self, appid):
        sid = str(appid)
        if sid not in self.cfg:
            self.cfg[sid] = {}

    @Slot(int, result=str)
    def getLocalExe(self, appid: int) -> str:
        return self.cfg.get(str(appid), {}).get("exe", "")

    @Slot(int)
    def chooseExe(self, appid: int):
        dialog = QFileDialog()
        dialog.setWindowTitle("Choisir l'exécutable du jeu")
        dialog.setFileMode(QFileDialog.ExistingFile)
        dialog.setNameFilter("Programmes (*.exe);;Tous les fichiers (*.*)")
        if dialog.exec():
            files = dialog.selectedFiles()
            if files:
                self._ensure_entry(appid)
                self.cfg[str(appid)]["exe"] = files[0]
                save_config(self.cfg)

    @Slot(int)
    def launchLocalExe(self, appid: int):
        path = self.getLocalExe(appid)
        if not path:
            print("Pas de .exe configuré pour", appid)
            return
        if not os.path.isfile(path):
            print("Chemin invalide :", path)
            return
        try:
            subprocess.Popen(path)
        except Exception as e:
            print("Erreur lancement local :", e)


def main():
    app = QApplication(sys.argv)
    engine = QQmlApplicationEngine()

    backend = Backend()
    engine.rootContext().setContextProperty("backend", backend)
    engine.rootContext().setContextProperty("gamesModel", GAMES)

    qml_path = os.path.abspath("main.qml")
    engine.load(QUrl.fromLocalFile(qml_path))
    if not engine.rootObjects():
        sys.exit(-1)

    sys.exit(app.exec())


if __name__ == "__main__":
    main()
