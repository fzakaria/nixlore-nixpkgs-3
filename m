From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.breathe: 4.13.1 -> 4.14.0
Date: Wed, 11 Dec 2019 02:47:30 +0000
Message-ID: <75325.r330270898@nixpkgs.nixlore.dev>
In-Reply-To: <75325@nixpkgs.nixlore.dev>
References: <75325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75325#pullrequestreview-330270898
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

either this or sphinx should be updated to reflect that python2 is no longer supported

```
  ERROR: Sphinx requires at least Python 3.5 to run.
cannot build derivation '/nix/store/pr6mjnrsxgfmfy8qj3g0g5m5pn9y75v5-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 15 copied (54.0 MiB), 8.4 MiB DL]
error: build of '/nix/store/pr6mjnrsxgfmfy8qj3g0g5m5pn9y75v5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/75325
1 package failed to build:
python27Packages.breathe

2 package were built:
python37Packages.breathe python38Packages.breathe
```
