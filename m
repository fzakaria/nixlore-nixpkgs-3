From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connecting an Android MTP device fails
Date: Mon, 21 Oct 2019 07:36:15 +0000
Message-ID: <71509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71509
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Nixos 19.09 with KDE.

When trying to browse an android smartphone (MTP) via the KDE gui it fails with the error:
"The file or folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-1/ does not exist."
Same problem is already being discussed here since 2 years ago: https://bugs.kde.org/show_bug.cgi?id=387454

I did not have this problem in NixOS version 19.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71509
