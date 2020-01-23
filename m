From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-recoveryservicesbackup: 0.5.0 -> 0.6.0
Date: Thu, 23 Jan 2020 00:56:06 +0000
Message-ID: <78285.r347004075@nixpkgs.nixlore.dev>
In-Reply-To: <78285@nixpkgs.nixlore.dev>
References: <78285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78285#pullrequestreview-347004075
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure related to aiohttp
```
[5 built (1 failed), 1 copied (0.2 MiB), 0.2 MiB DL]
error: build of '/nix/store/5872hmzhygs285l3s8b1z7ymynxcm3kz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78285
1 package failed to build:
python38Packages.azure-mgmt-recoveryservicesbackup

3 package built:
azure-cli python27Packages.azure-mgmt-recoveryservicesbackup python37Packages.azure-mgmt-recoveryservicesbackup
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
