From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyGithub: 1.43.8 -> 1.44
Date: Wed, 23 Oct 2019 18:45:53 +0000
Message-ID: <71843.r306111300@nixpkgs.nixlore.dev>
In-Reply-To: <71843@nixpkgs.nixlore.dev>
References: <71843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71843#pullrequestreview-306111300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failure is unrelated)
cligh executable still seems to work

```
[5 built (2 failed), 42 copied (42.0 MiB), 12.7 MiB DL]
error: build of '/nix/store/ghqygxwqib41ywyyl5q25f3zcgnp294l-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71843
1 package failed to build:
python38Packages.PyGithub

4 package were build:
cligh python27Packages.PyGithub python37Packages.PyGithub sourcehut.dispatchsrht
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
