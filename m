From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Thu, 31 Aug 2017 01:58:59 +0000
Message-ID: <28777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to implement it the first time around. Whoops!

###### Motivation for this change

I broke it, I fix it. Should fix #28251. @cleverca22 do you have an easy harness to check this? It would be nice to add to the installer tests but I can't really engage with any of the VM tests easily since I don't have a machine that can run them right now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28777
base-commit: b4824605be8c2a470c5e190f7b590142ab0fe058
