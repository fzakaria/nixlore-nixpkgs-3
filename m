From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpwn is broken in master on darwin
Date: Tue, 09 Sep 2014 23:46:48 +0000
Message-ID: <4019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4019
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build it fails on libusb complaining about '-no-cpp-precomp'. If you replace the libusb dependency with libusb1, it then fails with cmake trouble. Is hydra not building this stuff?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4019
