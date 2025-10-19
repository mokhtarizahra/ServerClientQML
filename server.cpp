#include "Server.h"
#include <QHostAddress>
#include <QByteArray>

Server::Server(QObject *parent) : QObject(parent)
{
    udpSocket = new QUdpSocket(this);
    connect(udpSocket, &QUdpSocket::readyRead, this, &Server::processPendingDatagrams);
}

void Server::startListening(int port)
{
    udpSocket->bind(QHostAddress::LocalHost, port);
}

void Server::processPendingDatagrams()
{
    while (udpSocket->hasPendingDatagrams()) {
        QByteArray datagram;
        datagram.resize(udpSocket->pendingDatagramSize());
        udpSocket->readDatagram(datagram.data(), datagram.size());

        QString message = QString::fromUtf8(datagram);
        emit messageReceived(message);
    }
}
