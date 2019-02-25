From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnunet: fix typo in `PrivateTmp` parameter
Date: Mon, 25 Feb 2019 12:54:36 +0000
Message-ID: <56343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56343
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Systemd expects `PrivateTmp` and not `PrivateTemp` in the service
configuration.

I found this by chance while grepping through nixpkgs…


###### Things done

Haven't tested GNUnet after this change since there was also no test to easily get into it.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56343
base-commit: f3a676a88cdde63862a8cf7c232fc4f6e7eddaef
