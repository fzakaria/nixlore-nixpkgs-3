From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] initial package for TREZOR Bitcoin hardware wallet browser plugin
Date: Wed, 06 Aug 2014 00:06:46 +0000
Message-ID: <3475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin allows a browser to access a TREZOR device.
It requires a udev rule and a wrapped browser to operate.

Unfortunately it only comes in a deb package or a RPM, so it is marked **unfree**.

Tested with a trezor and firefox.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3475
base-commit: 007232ff8f99a086ce58c193d9aaa8ceaa023541
