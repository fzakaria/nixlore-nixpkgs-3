From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.validators: 0.13.0 -> 0.14.0
Date: Mon, 30 Sep 2019 02:27:30 +0000
Message-ID: <69920.r294727489@nixpkgs.nixlore.dev>
In-Reply-To: <69920@nixpkgs.nixlore.dev>
References: <69920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69920#pullrequestreview-294727489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python3Packages.starfish is broken on master)

```
[3 built (1 failed), 10 copied (92.2 MiB), 28.3 MiB DL]
error: build of '/nix/store/0lx9d4rdw6k5s9rypj5qn5fz78y6xqai-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69920
1 package failed to build:
python37Packages.starfish

2 package were build:
python27Packages.validators python37Packages.validators
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
