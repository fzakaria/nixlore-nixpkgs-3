From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-mgmt-netapp: 0.7.0 -> 0.8.0
Date: Thu, 23 Jan 2020 00:59:56 +0000
Message-ID: <78284.r347005233@nixpkgs.nixlore.dev>
In-Reply-To: <78284@nixpkgs.nixlore.dev>
References: <78284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78284#pullrequestreview-347005233
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failure related to aiohttp

```
[4 built (1 failed), 1 copied (0.1 MiB), 0.1 MiB DL]
error: build of '/nix/store/bxk1brrc32dmsahdfmgbbfxc9ldgqpis-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78284
1 package failed to build:
python38Packages.azure-mgmt-netapp

2 package built:
azure-cli python37Packages.azure-mgmt-netapp
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
