From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added tuareg emacs mode and fixed some other emacs mode.
Date: Sat, 08 Jun 2013 20:23:30 +0000
Message-ID: <603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding tuareg-mode (an improved emacs mode for ocaml),
I checked that all emacs-mode succesfully compiles and install with emacs 24 (I fixed all the non working ones). The fixed modes are
- fdee
- quack
- session managment

The only one that do not work after this patch is ecb. After some search, it seems that it should use an integrated "decet" inside emacs 23.2 or 24, but it still depends on 
an external decet. I tried various things and failed, therefore I commented this emacs mode.

I also tested with emacs 23 ... and at least gist fails to compile and install. 

I still do a pull request because I fixed some mode at least.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603
base-commit: 8c4a613f3a478c1cb2994fb9df3b0eb92d4c7885
