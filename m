From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux kernel: increase build timeout from 2 to 4 hrs
Date: Sun, 30 Sep 2018 19:57:50 +0000
Message-ID: <47564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47564
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We've recently seen a many kernel build timeouts on hydra like this: https://hydra.nixos.org/eval/1481520?filter=linuxPackage  so let's increase the timeout.
We'll see if 4 hours are sufficient (hey, it's a lot faster than chromium builds :smile:)

Please backport to 18.09, ZHF #45960. 

###### Things done

- [x] noop, just increased timeout

---
cc @vcunat @samueldr @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47564
base-commit: 71a3d37880ed99a5902ade05b9d872502d97bad7
