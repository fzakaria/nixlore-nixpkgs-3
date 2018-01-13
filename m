From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutegram: Build with qt59
Date: Sat, 13 Jan 2018 10:15:53 +0000
Message-ID: <33823.c357423648@nixpkgs.nixlore.dev>
In-Reply-To: <33823@nixpkgs.nixlore.dev>
References: <33823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33823#issuecomment-357423648
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
$ cutegram
No file found for ".xml" , even though update-mime-info said it would exist.
Either it was just removed, or the directory doesn't have executable permission... ("/home/joerg/.data/mime", "/home/joerg/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
QQmlComponent: Component is not ready
"file:///nix/store/dwsb51655dngkyl326w8kjjb7xx9gw0m-cutegram-2.7.1/share/cutegram/themes//Abrisham.qml:22 Type AsemanStyles.ButtonStyle unavailable\nqrc:///asemantools/qml/AsemanTools/Controls/Styles/Desktop/ButtonStyle.qml:3 module \"QtGraphicalEffects\" is not installed\n"
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
No file found for ".xml" , even though update-mime-info said it would exist.
Either it was just removed, or the directory doesn't have executable permission... ("/home/joerg/.data/mime", "/home/joerg/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
```

screen stays black: https://dl.thalheim.io/-zkYnTB9kNhIxBm4kGjSYQ/2018-01-13.vkuux.png
