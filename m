From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixOS: keyboard not working after boot
Date: Tue, 03 Feb 2015 23:39:47 +0000
Message-ID: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install nixos via uefi installation and a usb stick, following this guide: http://nixaid.com/usb-bootable-nixos-uefi/

It starts correctly until the point in which I'm expected to login as root with an empty password. At that point, my keyboard seems incapable of input, so I can't login and have to reboot.

I tried the procedure with nixos 14.12 (both minimal and graphical stable cds) and the current snapshot of 15.05 minimal (nixos-minimal-15.05pre57108.96d6344). My machine is a Sony Vaio Duo 11.

What should I add to the setup to make the keyboard work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6132
