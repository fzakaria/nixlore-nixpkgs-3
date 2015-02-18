From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builtins.readDir on XFS still broken in nixpkgs 'master' and 'release-14.12'
Date: Wed, 18 Feb 2015 08:47:21 +0000
Message-ID: <6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6424
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XFS fix for builtins.readDir still didn't make it to master / 14.12, effectively blocking XFS folks from using it:

https://github.com/NixOS/nix/commit/2a3b1df42317b34619b6770f1589f87521d2d6f1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6424
