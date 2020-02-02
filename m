From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.odfpy: 1.4.0 -> 1.4.1
Date: Sun, 02 Feb 2020 15:47:57 +0000
Message-ID: <79060.r351949975@nixpkgs.nixlore.dev>
In-Reply-To: <79060@nixpkgs.nixlore.dev>
References: <79060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79060#pullrequestreview-351949975
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures are broken on master

```
[12 built (2 failed), 126 copied (513.9 MiB), 131.9 MiB DL]
error: build of '/nix/store/i9cc87xi4khpl8rdlf15pajz800hqvpy-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79060
2 package failed to build:
python37Packages.tablib python38Packages.tablib

7 package built:
calibre python27Packages.mwlib python27Packages.mwlib-rl python27Packages.odfpy python27Packages.tablib python37Packages.odfpy python38Packages.odfpy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
