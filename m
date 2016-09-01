From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate to Python 3 as default install
Date: Thu, 01 Sep 2016 10:31:54 +0000
Message-ID: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] [Remove bloated Python modules such as tcl/tk (see Python 2 how it's done)](https://github.com/NixOS/nixpkgs/pull/19309)
- [ ] identify python2 dependencies in common environments (server,kde,gnome,e17)
- [x] [Migrate `nixos/modules/system/boot/loader/systemd-boot` (or alternatively, seems simple enough to rewrite in some other language)](https://github.com/NixOS/nixpkgs/issues/19102)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18185
