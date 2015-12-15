From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slurm-llnl: 14.11.5 -> 14-11-5-1
Date: Tue, 15 Dec 2015 01:33:23 +0000
Message-ID: <11725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11725
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix http://hydra.nixos.org/build/28880801/nixlog/10.

Details:
Upstream moved `src` to [github](http://www.schedmd.com/#repos).
This is not an update, just a `src` fix but as upstream version scheme has changed from `X.Y.Z` to `X-Y-Z-A` the version label changed.
The archives page is [here](https://github.com/SchedMD/slurm/releases) and newer versions are available.

cc maintainer @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11725
base-commit: 29ab5c3b9c176bef496d33510499622f445783bf
