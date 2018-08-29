From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable iwd support in networkmanager build
Date: Wed, 29 Aug 2018 18:56:06 +0000
Message-ID: <45762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45762
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Networkmanager has support for iwd (the iNet wireless daemon).
I suggest passing --with-iwd to the configure script, to enable support for it.

The next step might be to make a convenient option to use iwd with networkmanager, which inserts
 ''
[device]
wifi.backend=iwd
''
into the config. I would consider that an optional goody however.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45762
