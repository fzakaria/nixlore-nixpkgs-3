From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.protobuf doesn't install native libraries
Date: Tue, 16 Feb 2016 17:18:54 +0000
Message-ID: <13043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13043
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed this accidentially while working on https://github.com/NixOS/nixpkgs/pull/13035 -- `installFlags` on [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L15242) doesn't actually do anything. I don't know how to fix this because the flag needs to be used for `setup.py` and I don't know how to propagate it.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13043
