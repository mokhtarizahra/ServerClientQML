#ifndef CLIENT_H
#define CLIENT_H

#include <QObject>
#include <QUdpSocket>

class Client : public QObject
{
    Q_OBJECT
public:
    explicit Client(QObject *parent = nullptr);

    Q_INVOKABLE void sendMessage(const QString &message);

signals:
    void messageSent(const QString &message);

private:
    QUdpSocket *udpSocket;
    int port = 8888;
};

#endif // CLIENT_H
