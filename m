From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.loguru: 0.4.1 -> 0.5.0
Date: Wed, 27 May 2020 18:51:51 +0000
Message-ID: <88684.r419515614@nixpkgs.nixlore.dev>
In-Reply-To: <88684@nixpkgs.nixlore.dev>
References: <88684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88684#pullrequestreview-419515614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in google-music-scripts
```
  ERROR: Could not find a version that satisfies the requirement loguru<0.5.0,>=0.4.0 (from google-music-scripts==4.3.0) (from versions: none)
  ERROR: No matching distribution found for loguru<0.5.0,>=0.4.0 (from google-music-scripts==4.3.0)
cannot build derivation '/nix/store/kwpmmjv6dyb8sb44xwfvmcc75m2wrs1k-env.drv': 1 dependencies couldn't be built
[6 built (1 failed), 85 copied (51.9 MiB), 16.3 MiB DL]
error: build of '/nix/store/kwpmmjv6dyb8sb44xwfvmcc75m2wrs1k-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/88684
1 package failed to build:
google-music-scripts

5 packages built:
flexget python37Packages.aria2p python37Packages.loguru python38Packages.aria2p python38Packages.loguru
```
