From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix cjdns json config
Date: Wed, 15 Apr 2015 15:37:52 +0000
Message-ID: <7394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7394
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config submodules now seem to come out with a '_module' attr, so that needs to be removed before converting to the cjdns json config format.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7394
base-commit: 35910404681a3812472d4463128b6adbeac9e0aa
