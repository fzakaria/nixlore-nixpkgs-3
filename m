From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.spyder-kernels: 0.5.2 -> 1.0.1
Date: Sat, 30 Nov 2019 02:20:20 +0000
Message-ID: <74608.r324873936@nixpkgs.nixlore.dev>
In-Reply-To: <74608@nixpkgs.nixlore.dev>
References: <74608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74608#pullrequestreview-324873936
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

don't merge, 2 regressions:

```
[4 built (3 failed), 207 copied (613.8 MiB), 129.7 MiB DL]
error: build of '/nix/store/hmc622ri1sdylnl18mp15rxy30vr671v-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74608
3 package failed to build:
python27Packages.spyder spyder python38Packages.spyder

3 package were built:
python27Packages.spyder-kernels python37Packages.spyder-kernels python38Packages.spyder-kernels
```
