From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/utils: Make the set recursive again, unbreak eval
Date: Sun, 08 Sep 2019 11:32:18 +0000
Message-ID: <68308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68308
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#66274 and 08f68313a47a2093dc0f408a706b2c125bc59c95 had a logical conflict that broke eval. This fixes it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68308
base-commit: 7e534e3eeb4ac4d786584467932efeb0c4d5669c
