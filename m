From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ardour: 4.1 -> 4.2 (fix the git revision and hash to _really_ pull the latest 4.2)
Date: Wed, 14 Oct 2015 14:54:22 +0000
Message-ID: <10388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10388
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default ardour package claimed to be based off version 4.2 but pulled a git rev which corresponded to 4.1. This PR just fixes the git rev and hash.

The nix exp also has some probably unnecessary cruft in it which I'll take a look at when 4.3 comes out.

Compiled and runs locally on channel 15.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10388
base-commit: e57024f821c94caf5684964474073649b8b6356b
