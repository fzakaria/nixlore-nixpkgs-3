From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 8.0.0 -> 9.0.0
Date: Mon, 06 Apr 2020 18:51:31 +0000
Message-ID: <84486.r388526956@nixpkgs.nixlore.dev>
In-Reply-To: <84486@nixpkgs.nixlore.dev>
References: <84486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84486#pullrequestreview-388526956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
[9 built (1 failed), 282 copied (1199.4 MiB), 88.6 MiB DL]
error: build of '/nix/store/rqrhmd0jlmndhz77k87fn1ifz7cmrav5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84486
1 package failed to build:
fluidasserts

3 packages built:
azure-cli python27Packages.azure-mgmt-storage python37Packages.azure-mgmt-storage
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
