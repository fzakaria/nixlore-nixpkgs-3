From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.shodan: 1.17.0 -> 1.19.0
Date: Wed, 23 Oct 2019 16:30:07 +0000
Message-ID: <71830.r306026943@nixpkgs.nixlore.dev>
In-Reply-To: <71830@nixpkgs.nixlore.dev>
References: <71830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71830#pullrequestreview-306026943
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are unrelated python38 issues)
no regressions

```
[3 built (2 failed), 6 copied (3.3 MiB), 0.6 MiB DL]
error: build of '/nix/store/adbfjfpgn7wipw6xby8nlkaj795981ii-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71830
1 package failed to build:
python38Packages.shodan

2 package were build:
python27Packages.shodan python37Packages.shodan
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
