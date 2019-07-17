From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport request: commited pull request #58515 from master to 19.03
Date: Wed, 17 Jul 2019 16:25:45 +0000
Message-ID: <64990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64990
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This fixes hp tools, like hplip-gui.


### Steps to reproduce
Without patch, I get

```
[userp@nix01:~]$ hp-toolbox 

HP Linux Imaging and Printing System (ver. 3.19.1)
HP Device Manager ver. 15.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: No module named enum

[userp@nix01:~]$ nixos-version
19.03.173144.973a2705351 (Koi)
```

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64990
