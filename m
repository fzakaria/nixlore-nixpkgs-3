From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.91 -> 4.93.2
Date: Thu, 29 Aug 2019 01:01:49 +0000
Message-ID: <67658.r281174594@nixpkgs.nixlore.dev>
In-Reply-To: <67658@nixpkgs.nixlore.dev>
References: <67658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67658#pullrequestreview-281174594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 packages broken on master)
diff LGTM
executable seems to work

```
[52 built (5 failed), 1099 copied (6997.6 MiB), 1114.8 MiB DL]
error: build of '/nix/store/1gjpasid24ljx03ryqgbrzgqfdbdihhz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67658
3 package are marked as broken and were skipped:
python27Packages.nixpart python37Packages.blivet python37Packages.nixpart

2 package failed to build:
python37Packages.dftfit python37Packages.nixpart0

39 package were build:
adafruit-ampy argus ecryptfs enpass gitAndTools.gitAnnex gitAndTools.git-annex-metadata-gui gitless orca lsh lsof magic-wormhole pantheon.elementary-session-settings paperless python27Packages.bitbucket_api python27Packages.blivet python27Packages.magic-wormhole python27Packages.monty python27Packages.nixpart0 python27Packages.pymatgen python27Packages.python-dotenv python27Packages.python-packer python27Packages.sh python27Packages.sumo python27Packages.txtorcon python37Packages.git-annex-adapter python37Packages.lammps-cython python37Packages.monty python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.python-dotenv python37Packages.python-packer python37Packages.sh python37Packages.sumo python37Packages.txtorcon spaceFM tahoe-lafs tgt tor-arm transporter
```
PR for one of the broken packages located here: #67665

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
