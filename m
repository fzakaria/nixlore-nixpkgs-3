From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.jool: 3.5.7 -> unstable-20180706
Date: Mon, 24 Sep 2018 17:59:18 +0000
Message-ID: <47284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47284
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

3.5.7 [doesn't build with kernel 4.14.71](https://hydra.nixos.org/job/nixpkgs/trunk/linuxPackages.jool.x86_64-linux).
Needs most recent upstream revision to build, which supports kernels up to 4.17.

Relevant for ZHF #45960 

###### Things done

- [x] built in a sandbox on NixOS

---
cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47284
base-commit: d123b30ed1abd706c51c65bbf58ce5f8b882ad88
