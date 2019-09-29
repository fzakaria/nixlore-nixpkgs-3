From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.xxhash: 1.3.0 -> 1.4.1
Date: Sun, 29 Sep 2019 01:35:57 +0000
Message-ID: <69932.r294660195@nixpkgs.nixlore.dev>
In-Reply-To: <69932@nixpkgs.nixlore.dev>
References: <69932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69932#pullrequestreview-294660195
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in the pyre package

```
    ERROR: Could not find a version that satisfies the requirement xxhash~=1.3.0 (from pyre-check==0.0.22) (from versions: none)
  ERROR: No matching distribution found for xxhash~=1.3.0 (from pyre-check==0.0.22)
cannot build derivation '/nix/store/c6343gc3f9bjr2v4fpi055xlpxsg0wfp-env.drv': 1 dependencies couldn't be built
[5 built (1 failed), 36 copied (674.8 MiB), 277.6 MiB DL]
error: build of '/nix/store/c6343gc3f9bjr2v4fpi055xlpxsg0wfp-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69932
1 package failed to build:
pyre

4 package were build:
python27Packages.uproot python27Packages.xxhash python37Packages.uproot python37Packages.xxhash
```
