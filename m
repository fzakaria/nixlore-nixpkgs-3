From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutegram: Build with qt59
Date: Mon, 12 Feb 2018 04:09:07 +0000
Message-ID: <33823.c364824561@nixpkgs.nixlore.dev>
In-Reply-To: <33823@nixpkgs.nixlore.dev>
References: <33823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33823#issuecomment-364824561
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After putting in my system closure and reboot (current master):

```
> cutegram 
QQmlComponent: Component is not ready
"file:///nix/store/xyqbq9781wr3qqw1nd15w99li9pgmp38-cutegram-2.7.1/share/cutegram/themes//Abrisham.qml:3 module \"QtQuick\" is not installed\n"
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
^C⏎                        
```
