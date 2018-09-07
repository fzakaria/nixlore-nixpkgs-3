From: "nicolaevladescu" <nicolaevladescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix making the partition bootable instructions
Date: Fri, 07 Sep 2018 10:13:25 +0000
Message-ID: <46309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46309
X-GitHub-Login: nicolaevladescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In util-linux 2.31.1 fdisk moved the "a" command for making a partition bootable, to "A" in expert mode.
###### Things done
Nothing, it's just documentation.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46309
base-commit: d710765f52f71e0cc6cf331678677a36aabfda1c
