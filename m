From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sun, 01 Apr 2018 23:30:44 +0000
Message-ID: <38218.c377825061@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377825061
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`monero-wallet-gui` fails to start for me:

```
app startd
available width:  1920
available height:  1080
devicePixelRatio:  1
screen height:  1920
screen width:  1080
screen logical dpi:  96
screen Physical dpi:  176.271
screen calculated ratio:  1.37712
QQmlApplicationEngine failed to load component
qrc:///main.qml:1043 Type StandardDialog unavailable
qrc:///components/StandardDialog.qml:30 module "QtQuick.Controls" version 2.0 is not installed

Error: no root objects
```
