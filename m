From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3-3.6.4 could not download from any binary cache
Date: Sun, 14 Jan 2018 08:34:57 +0000
Message-ID: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Version 17 and 18 tested and affected.  Initial system build/install, build with Gnome enabled.

https://cache.nixos.org/0cwxmyjyh1cr3xss6dqsrpmhcmwk89p4zkr59jpds1171z52k8p8.nar.xz
failed downloading from any binary cache.

Install fails.  :(
![screen shot 2018-01-14 at 3 18 15 am](https://user-images.githubusercontent.com/2250179/34914202-ae08d236-f8db-11e7-8de5-d34c4fc18859.png)


Is there any way to specify nixos to build from source when it can't download from binary caches?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33852
