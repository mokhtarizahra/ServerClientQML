#include "Client.h"
#include <QHostAddress>

Client::Client(QObject *parent) : QObject(parent)
{
    udpSocket = new QUdpSocket(this);
}

void Client::sendMessage(const QString &message)
{
    QByteArray data = message.toUtf8();
    udpSocket->writeDatagram(data, QHostAddress::LocalHost, port);

    emit messageSent(message);
}
