From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.plumbum: 1.6.7 -> 1.6.8
Date: Sat, 02 Nov 2019 23:33:53 +0000
Message-ID: <72618.r310793225@nixpkgs.nixlore.dev>
In-Reply-To: <72618@nixpkgs.nixlore.dev>
References: <72618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72618#pullrequestreview-310793225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failure related to python3.8)
diff LGTM
flexget still seems to work

```
[7 built (1 failed), 1 copied (0.1 MiB), 0.0 MiB DL]
error: build of '/nix/store/5haj3056mmgzwn9az39jlxjgv5wxid7g-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72618
1 package failed to build:
python38Packages.rpyc

6 package were build:
flexget python27Packages.plumbum python27Packages.rpyc python37Packages.plumbum python37Packages.rpyc python38Packages.plumbum
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
