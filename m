From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.apptools: 4.4.0 -> 4.5.0
Date: Sat, 07 Mar 2020 00:01:36 +0000
Message-ID: <81583.r370694136@nixpkgs.nixlore.dev>
In-Reply-To: <81583@nixpkgs.nixlore.dev>
References: <81583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81583#pullrequestreview-370694136
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

seems to cause some regressions:
```
[1 built (1 failed), 4 copied (169.4 MiB), 27.8 MiB DL]
error: build of '/nix/store/fp08bgvr18akarj80dpa8iyps8447j3p-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81583
3 package failed to build:
python27Packages.apptools python27Packages.envisage python27Packages.mayavi
```
