From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.praw: 6.0.0 -> 6.3.1
Date: Thu, 04 Jul 2019 13:12:58 +0000
Message-ID: <64277.c508478011@nixpkgs.nixlore.dev>
In-Reply-To: <64277@nixpkgs.nixlore.dev>
References: <64277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64277#issuecomment-508478011
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review pr 64277` fails on 6 packages, but all 6 are broken on master, so I don't think it's a regression

```
[142 built (6 failed), 483 copied (2507.3 MiB), 640.3 MiB DL]
error: build of '/nix/store/qc4p4ciq8dn1ipcfhy14x9m5siqbpgvz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64277
6 package failed to build:
appdaemon python27Packages.imbalanced-learn python27Packages.sumo python37Packages.imbalanced-learn python37Packages.sopel python37Packages.sumo

141 package were build:
```
