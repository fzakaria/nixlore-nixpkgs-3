From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.dpdk: 16.07 -> 16.11
Date: Wed, 23 Nov 2016 05:26:05 +0000
Message-ID: <20642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20642
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

> nix-build -A linuxPackages.dpdk -A linuxPackages_latest.dpdk

Fixes build against recent kernels

Probably good to pick to release but I've yet to verify the build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20642
base-commit: a6f392abd6c40cc3894dfa3d9a34b88577912ddf
