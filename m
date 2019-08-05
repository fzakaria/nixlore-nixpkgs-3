From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kde_applications: 19.04.1 -> 19.08.0; kdeFrameworks: 5.58 -> 5.61; plasma-5: 5.15.5 -> 5.16.4
Date: Mon, 05 Aug 2019 09:15:58 +0000
Message-ID: <65561.c518154558@nixpkgs.nixlore.dev>
In-Reply-To: <65561@nixpkgs.nixlore.dev>
References: <65561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65561#issuecomment-518154558
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, using it since last week or so. 

The bluetooth applet is still broken:
```
Error loading QML file: file:///nix/store/wdq1nqm5x8bw35hnn4h2ajn3cfa334c0-bluedevil-5.16.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml:24:1: module "org.kde.bluezqt" is not installed
```

It was already broken before, but we should fix it with this update.

Then I have the feeling that the new notification system maybe misses something. The notification are glitching into the view and disorting windows below it some time, but I'm not sure if that is KDE's fault. :woman_shrugging:
