From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix #4019
Date: Thu, 11 Sep 2014 03:11:42 +0000
Message-ID: <4032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4032
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depend on libusb1, which is newer (should the default libusb be 1?), and clear a cmake flag on Darwin to stop it from complaining.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4032
base-commit: ff1b7aa33298ceae8e604fc89c8276f8c8ed62de
