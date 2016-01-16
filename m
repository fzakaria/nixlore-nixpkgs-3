From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde5 : module org.kde.bluezqt is not installed
Date: Sat, 16 Jan 2016 06:33:01 +0000
Message-ID: <12415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12415
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have :

```
hardware.bluetooth.enable = true;
```

and a default kde 5 installation from nixos unstable master.

When I click on the bluetooth icon in the task bar a message containing the following appears :

```
Error loading QML file: file:///nix/store/9mh7a19632zxg3g8xl2mq6iaq99qlfbf-bluedevil-5.5.3/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml:25:1: module "org.kde.bluezqt" is not installed
```

So I cannot use the bluetooth applet in kde 5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12415
