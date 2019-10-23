From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.grequests: 0.3.0 -> 0.4.0
Date: Wed, 23 Oct 2019 08:12:36 +0000
Message-ID: <71781.r305703970@nixpkgs.nixlore.dev>
In-Reply-To: <71781@nixpkgs.nixlore.dev>
References: <71781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71781#pullrequestreview-305703970
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)

```
[6 built (5 failed), 100 copied (135.1 MiB), 24.7 MiB DL]
error: build of '/nix/store/f766gx2jc3m3h13rrjvgv541lw941f7n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71781
4 package failed to build:
python27Packages.tokenserver python38Packages.grequests python38Packages.pyfxa syncserver

5 package were build:
python27Packages.grequests python27Packages.pyfxa python37Packages.grequests python37Packages.pyfxa searx
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
