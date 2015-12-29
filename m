From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cool-retro-term fails to run
Date: Tue, 29 Dec 2015 22:59:35 +0000
Message-ID: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `$ nix-env -i cool-retro-term`, cool-retro-term doesn't seem to work. When attempting to run, it outputs errors and hangs:

```
$ cool-retro-term --verbose
QQmlApplicationEngine failed to load component
qrc:/main.qml:23 module "QtQuick.Controls" is not installed
qrc:/main.qml:24 module "QtGraphicalEffects" is not installed
qrc:/main.qml:23 module "QtQuick.Controls" is not installed
qrc:/main.qml:24 module "QtGraphicalEffects" is not installed
```

This is on the current nixos-unstable channel:

```
$ nixos-version 
16.03pre73316.93d8671 (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12027
