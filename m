From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: fix libsystemd-journal
Date: Tue, 01 Nov 2016 17:43:13 +0000
Message-ID: <20061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20061
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why it broke in the first place, in an earlier version it had `jailbreak = true;` and sytstemd was set to the correct version in `hackage-packages.nix`. Did something with `hackage2nix` change @peti?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20061
base-commit: 5926192e553f614aeed006cdf3b304f43fdcf148
