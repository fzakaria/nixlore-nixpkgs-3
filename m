From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: updateScript: always pass in meta.position as first argument
Date: Sat, 24 Nov 2018 12:52:52 +0000
Message-ID: <50984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

What do you think of always passing in certain arguments to update scripts? I think passing `meta.position` is very helpful. Note I did this in https://github.com/NixOS/nixpkgs/pull/50983 in the `updateScript` itself, but I think it would be better to implement it in `update.nix`. It's trivial to implement (also in #50977), but it may break other update scripts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50984
