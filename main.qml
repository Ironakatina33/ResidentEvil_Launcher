import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    id: root
    width: 1280
    height: 720
    visible: true
    color: "#000000"
    title: "Resident Evil Launcher"

    property int currentIndex: 0
    property var currentGame: gamesModel.length > 0 ? gamesModel[currentIndex] : null

    onCurrentIndexChanged: {
        if (gamesModel.length > 0 && currentIndex >= 0 && currentIndex < gamesModel.length) {
            currentGame = gamesModel[currentIndex]
        }
    }

    Component.onCompleted: {
        if (gamesModel.length > 0) currentIndex = 0
    }

    Item {
        id: mainContent
        anchors.fill: parent
        focus: true

        Keys.onLeftPressed: if (currentIndex > 0) currentIndex--
        Keys.onRightPressed: if (currentIndex < gamesModel.length - 1) currentIndex++

        // ===== FOND PAR JEU =====
        Image {
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            smooth: true
            source: currentGame
                    ? "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/"
                      + currentGame.appid + "/library_hero.jpg"
                    : ""
            opacity: 0.42
        }

        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#000000f0" }
                GradientStop { position: 0.4; color: "#050711e6" }
                GradientStop { position: 1.0; color: "#000000ff" }
            }
        }

        // ===== PARTICULES =====
        Item {
            anchors.fill: parent
            opacity: 0.25

            Repeater {
                model: 40
                delegate: Rectangle {
                    width: 2
                    height: 14
                    radius: 1
                    color: "#ff1744"
                    x: Math.random() * parent.width
                    property real startY: Math.random() * parent.height
                    y: startY
                    opacity: 0.25 + Math.random() * 0.3

                    SequentialAnimation on y {
                        loops: Animation.Infinite
                        NumberAnimation {
                            from: parent.height + 40
                            to: -60
                            duration: 8000 + Math.random() * 6000
                            easing.type: Easing.InOutQuad
                        }
                    }
                }
            }
        }

        // ===== CONTENU =====
        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 16

            // ---------- HEADER AAA ----------
            Row {
                id: headerRow
                width: parent.width
                height: 70
                spacing: 16

                // Bloc titre
                Rectangle {
                    id: titleBlock
                    height: parent.height
                    width: 430
                    radius: 14
                    color: "#060910ee"
                    border.color: "#2b313f"
                    border.width: 1

                    // léger backlight rouge
                    Rectangle {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        height: 3
                        radius: 2
                        color: "#ff1744"
                        opacity: 0.9
                    }

                    // petit accent vertical
                    Rectangle {
                        width: 3
                        height: parent.height - 10
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        radius: 2
                        color: "#ff1744"
                        opacity: 0.7
                    }

                    Row {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10

                        // Icone simple “biohazard”
                        Column {
                            width: 40
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 2

                            Rectangle {
                                width: 24
                                height: 24
                                radius: 12
                                color: "#151823"
                                border.width: 1
                                border.color: "#ff1744"

                                Text {
                                    anchors.centerIn: parent
                                    text: "⚠"
                                    color: "#ff1744"
                                    font.pixelSize: 13
                                }
                            }

                            Text {
                                text: "RE ENGINE"
                                color: "#808696"
                                font.pixelSize: 8
                                horizontalAlignment: Text.AlignHCenter
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }

                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 2

                            Row {
                                spacing: 4

                                Text {
                                    text: "RESIDENT"
                                    color: "#eceff1"
                                    font.pixelSize: 22
                                    font.bold: true
                                }
                                Text {
                                    text: "EVIL"
                                    color: "#ff1744"
                                    font.pixelSize: 22
                                    font.bold: true
                                }
                            }

                            Rectangle {
                                width: 180
                                height: 1
                                color: "#3c4253"
                            }

                            Row {
                                spacing: 6

                                Text {
                                    text: "COLLECTION LAUNCHER"
                                    color: "#cfd8dc"
                                    font.pixelSize: 10
                                }

                                Text {
                                    text: "•"
                                    color: "#616875"
                                    font.pixelSize: 10
                                }

                                Text {
                                    text: "since 1996"
                                    color: "#8d939f"
                                    font.pixelSize: 9
                                }
                            }
                        }
                    }
                }

                // Légende Canon / Spin-off
                Rectangle {
                    height: parent.height
                    width: 170
                    radius: 14
                    color: "#11141d"
                    border.color: "#343844"
                    border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10

                        Rectangle {
                            width: 10; height: 10; radius: 5
                            color: "#4caf50"
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: "Canon"
                            color: "#eceff1"
                            font.pixelSize: 10
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Rectangle {
                            width: 10; height: 10; radius: 5
                            color: "#e53935"
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: "Spin-off"
                            color: "#eceff1"
                            font.pixelSize: 10
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                // Info jeu courant (petit HUD à droite)
                Item {
                    id: currentInfo
                    height: parent.height
                    width: parent.width - titleBlock.width - 170 - 32

                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.right: parent.right
                        spacing: 2

                        Text {
                            text: currentGame ? currentGame.title : "Sélectionne un jeu avec ◀ ▶"
                            color: "#e0e0e0"
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignRight
                            elide: Text.ElideRight
                            width: parent.width
                        }

                        Text {
                            text: currentGame
                                  ? (currentGame.category + " • " + currentGame.year)
                                  : ""
                            color: "#9ea6b5"
                            font.pixelSize: 10
                            horizontalAlignment: Text.AlignRight
                            width: parent.width
                        }
                    }
                }
            }

            // ---------- BANDEAU INFOS + BOUTONS ----------
            Rectangle {
                id: infoBar
                width: parent.width
                height: 180
                radius: 18
                color: "#070a12dd"
                border.color: "#262b3b"
                border.width: 1

                Row {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 24

                    // Zone texte
                    Column {
                        id: leftInfo
                        width: parent.width - 320
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8

                        Row {
                            spacing: 10

                            Text {
                                text: currentGame ? currentGame.title : "Sélectionne un jeu..."
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                                elide: Text.ElideRight
                                width: parent.width - 140
                            }

                            Rectangle {
                                width: 80
                                height: 22
                                radius: 11
                                color: currentGame && currentGame.category === "Canon"
                                       ? "#2e7d32" : "#c62828"
                                visible: currentGame !== null

                                Text {
                                    anchors.centerIn: parent
                                    text: currentGame ? currentGame.category : ""
                                    color: "white"
                                    font.pixelSize: 11
                                }
                            }
                        }

                        Text {
                            text: currentGame
                                  ? "◀ ▶ ou souris pour naviguer. Lance via Steam, ouvre la page Steam, " +
                                    "regarde le trailer YouTube ou démarre ton .exe local."
                                  : ""
                            color: "#cfd8dc"
                            font.pixelSize: 11
                            wrapMode: Text.WordWrap
                            width: parent.width
                        }
                    }

                    // Zone boutons bien cadrée
                    Column {
                        id: buttonColumn
                        width: 280
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8

                        // style holographique de base
                        function buttonBgColor(enabled, hovered, down) {
                            if (!enabled)
                                return Qt.rgba(0.05, 0.06, 0.10, 0.3)
                            if (down)
                                return Qt.rgba(0.03, 0.05, 0.12, 0.95)
                            if (hovered)
                                return Qt.rgba(0.07, 0.10, 0.18, 0.95)
                            return Qt.rgba(0.05, 0.07, 0.13, 0.9)
                        }

                        // bouton Steam
                        Button {
                            id: btnSteam
                            text: "▶  Lancer sur Steam"
                            width: parent.width
                            height: 36
                            font.pixelSize: 13
                            enabled: currentGame !== null
                            background: Rectangle {
                                radius: 18
                                color: buttonColumn.buttonBgColor(btnSteam.enabled,
                                                                  btnSteam.hovered,
                                                                  btnSteam.down)
                                border.width: 2
                                border.color: btnSteam.down
                                              ? "#00bcd4"
                                              : (btnSteam.hovered ? "#00e5ff" : "#546e7a")
                            }
                            contentItem: Text {
                                text: btnSteam.text
                                font: btnSteam.font
                                color: btnSteam.enabled ? "white" : "#90a4ae"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            scale: btnSteam.down ? 0.97 : 1.0
                            Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutQuad } }
                            onClicked: if (currentGame)
                                Qt.openUrlExternally("steam://rungameid/" + currentGame.appid)
                        }

                        // bouton page Steam
                        Button {
                            id: btnPage
                            text: "🛒  Page Steam"
                            width: parent.width
                            height: 34
                            font.pixelSize: 13
                            enabled: currentGame !== null
                            background: Rectangle {
                                radius: 18
                                color: buttonColumn.buttonBgColor(btnPage.enabled,
                                                                  btnPage.hovered,
                                                                  btnPage.down)
                                border.width: 2
                                border.color: btnPage.down
                                              ? "#00bcd4"
                                              : (btnPage.hovered ? "#00e5ff" : "#37474f")
                            }
                            contentItem: Text {
                                text: btnPage.text
                                font: btnPage.font
                                color: btnPage.enabled ? "white" : "#90a4ae"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            scale: btnPage.down ? 0.97 : 1.0
                            Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutQuad } }
                            onClicked: if (currentGame)
                                Qt.openUrlExternally("https://store.steampowered.com/app/" + currentGame.appid)
                        }

                        // bouton trailer
                        Button {
                            id: btnTrailer
                            text: "🎬  Trailer YouTube"
                            width: parent.width
                            height: 34
                            font.pixelSize: 13
                            enabled: currentGame !== null && currentGame.trailerId !== undefined
                            background: Rectangle {
                                radius: 18
                                color: buttonColumn.buttonBgColor(btnTrailer.enabled,
                                                                  btnTrailer.hovered,
                                                                  btnTrailer.down)
                                border.width: 2
                                border.color: btnTrailer.down
                                              ? "#ff5252"
                                              : (btnTrailer.hovered ? "#ff8a80" : "#b71c1c")
                            }
                            contentItem: Text {
                                text: btnTrailer.text
                                font: btnTrailer.font
                                color: btnTrailer.enabled ? "white" : "#ef9a9a"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            scale: btnTrailer.down ? 0.97 : 1.0
                            Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutQuad } }
                            onClicked: if (currentGame)
                                Qt.openUrlExternally("https://www.youtube.com/watch?v=" + currentGame.trailerId)
                        }

                        Row {
                            spacing: 8
                            width: parent.width

                            Button {
                                id: btnExeLocal
                                text: "▶  .exe local"
                                width: (parent.width - 8) / 2
                                height: 32
                                font.pixelSize: 12
                                enabled: currentGame !== null && backend.getLocalExe(currentGame.appid) !== ""
                                background: Rectangle {
                                    radius: 16
                                    color: buttonColumn.buttonBgColor(btnExeLocal.enabled,
                                                                      btnExeLocal.hovered,
                                                                      btnExeLocal.down)
                                    border.width: 2
                                    border.color: btnExeLocal.down
                                                  ? "#00bfa5"
                                                  : (btnExeLocal.hovered ? "#1de9b6" : "#004d40")
                                }
                                contentItem: Text {
                                    text: btnExeLocal.text
                                    font: btnExeLocal.font
                                    color: btnExeLocal.enabled ? "white" : "#80cbc4"
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                scale: btnExeLocal.down ? 0.97 : 1.0
                                Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutQuad } }
                                onClicked: if (currentGame)
                                    backend.launchLocalExe(currentGame.appid)
                            }

                            Button {
                                id: btnChooseExe
                                text: "Choisir .exe…"
                                width: (parent.width - 8) / 2
                                height: 32
                                font.pixelSize: 12
                                enabled: currentGame !== null
                                background: Rectangle {
                                    radius: 16
                                    color: buttonColumn.buttonBgColor(btnChooseExe.enabled,
                                                                      btnChooseExe.hovered,
                                                                      btnChooseExe.down)
                                    border.width: 2
                                    border.color: btnChooseExe.down
                                                  ? "#90caf9"
                                                  : (btnChooseExe.hovered ? "#bbdefb" : "#546e7a")
                                }
                                contentItem: Text {
                                    text: btnChooseExe.text
                                    font: btnChooseExe.font
                                    color: btnChooseExe.enabled ? "white" : "#b0bec5"
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                scale: btnChooseExe.down ? 0.97 : 1.0
                                Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutQuad } }
                                onClicked: if (currentGame) backend.chooseExe(currentGame.appid)
                            }
                        }
                    }
                }
            }

            // ---------- CARROUSEL ----------
            Rectangle {
                id: carousel
                width: parent.width
                height: parent.height - headerRow.height - infoBar.height - 32
                radius: 18
                color: "#050711e0"
                border.color: "#181c28"
                border.width: 1

                ListView {
                    id: gamesView
                    anchors.fill: parent
                    anchors.margins: 18
                    orientation: ListView.Horizontal
                    spacing: 20
                    model: gamesModel
                    currentIndex: root.currentIndex
                    snapMode: ListView.SnapToItem
                    boundsBehavior: Flickable.StopAtBounds
                    highlightMoveDuration: 180

                    delegate: MouseArea {
                        id: cardArea
                        width: 260
                        height: 160
                        hoverEnabled: true
                        property bool selected: index === root.currentIndex

                        onClicked: root.currentIndex = index

                        Item {
                            anchors.centerIn: parent
                            width: parent.width
                            height: parent.height
                            scale: selected ? 1.06 : (cardArea.containsMouse ? 1.03 : 1.0)

                            Behavior on scale {
                                NumberAnimation { duration: 140; easing.type: Easing.OutQuad }
                            }

                            Rectangle {
                                anchors.fill: parent
                                radius: 16
                                color: selected ? "#1b2438" : "#0f131f"
                                border.width: selected ? 3 : (cardArea.containsMouse ? 2 : 0)
                                border.color: selected ? "#00e5ff" : "#546e7a"

                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 8
                                    spacing: 6

                                    Image {
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        width: parent.width - 16
                                        height: 100
                                        fillMode: Image.PreserveAspectFit
                                        smooth: true
                                        source:
                                            "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/"
                                            + modelData.appid + "/header.jpg"
                                    }

                                    Row {
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        spacing: 6

                                        Rectangle {
                                            width: 8
                                            height: 8
                                            radius: 4
                                            color: modelData.category === "Canon" ? "#66bb6a" : "#ef5350"
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Text {
                                            text: modelData.title
                                            font.pixelSize: 11
                                            color: "white"
                                            horizontalAlignment: Text.AlignHCenter
                                            width: 210
                                            wrapMode: Text.WordWrap
                                            elide: Text.ElideRight
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
