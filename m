From: "projedi" <projedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: Use /bin/hostname on darwin. Fixes #11012.
Date: Sun, 13 Dec 2015 20:08:26 +0000
Message-ID: <11691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11691
X-GitHub-Login: projedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nettools` are unavailable for Darwin and I don't know of the alternatives. So falling back to using `hostname` from the environment (as it was prior to #10841).

If there's a nix package with `hostname` for Darwin, please let me know, I'll fix this PR to use it instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11691
base-commit: 7bb418e02cf73fa6545e605ebab5a337b43e78a1
