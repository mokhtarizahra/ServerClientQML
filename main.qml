import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15

Window {
    visible: true
    width: 600
    height: 300
    title: "Client-Server QML Demo"
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: "#0a0a12" }
            GradientStop { position: 0.5; color: "#0d1b2a" }
            GradientStop { position: 1.0; color: "#1b263b" }
        }
    }

    Row {
        anchors.fill: parent
        spacing: 20
        padding: 20

        // ======= Client Section =======
        Column {
            spacing: 10
            width: 250

            Label {
                text: "Client"
                font.bold: true
                font.pointSize: 16
                color: "#00eeff"
            }

            TextField {
                id: messageField
                placeholderText: "Type your message..."
                width: parent.width
                color: "#ffffff"
                placeholderTextColor: "#8888aa"
                background: Rectangle {
                    radius: 4
                    color: "#1e2a38"
                    border.color: "#2a3a50"
                    border.width: 1
                }
            }

            Button {
                text: "Send"
                width: parent.width
                background: Rectangle {
                    radius: 4
                    color: "#2a3b55"
                    border.color: "#3a5b77"
                    border.width: 1
                }
                contentItem: Text {
                    text: parent.text
                    color: "#e0f0ff"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: parent.font
                }
                onClicked: {
                    client.sendMessage(messageField.text)
                    messageField.text = ""
                }
            }
        }

        Rectangle {
            width: 2
            color: "#2a3a50"
            height: parent.height
        }

        // ======= Server Section =======
        Column {
            spacing: 10
            width: 250

            Label {
                text: "Server"
                font.bold: true
                font.pointSize: 16
                color: "#00eeff"
            }

            Rectangle {
                width: parent.width
                height: 100
                color: "#1e2a38"
                radius: 5
                border.color: "#2a3a50"
                border.width: 1

                Text {
                    id: serverLabel
                    anchors.centerIn: parent
                    text: "Waiting for messages..."
                    color: "#c0d0e8"
                    wrapMode: Text.Wrap
                    horizontalAlignment: Text.AlignHCenter
                    font.pointSize: 12
                }
            }

            Connections {
                target: server
                onMessageReceived: {
                    serverLabel.text = message
                }
            }
        }
    }
}
