From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ignite: init at 0.2.1
Date: Tue, 14 Jan 2020 22:14:21 +0000
Message-ID: <77685.r342875085@nixpkgs.nixlore.dev>
In-Reply-To: <77685@nixpkgs.nixlore.dev>
References: <77685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77685#pullrequestreview-342875085
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM
has tests for ignite :+1: 

failure broken by python38Packages.pytorch
```
[9 built (1 failed), 103 copied (818.1 MiB), 170.2 MiB DL]
error: build of '/nix/store/wr425dbdcz6b140vwim73pkq9a9zz6q3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77685
1 package failed to build:
python38Packages.ignite

3 package were built:
python37Packages.ignite python37Packages.pynvml python38Packages.pynvml
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
