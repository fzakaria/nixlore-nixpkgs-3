From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyrsistent: 0.15.2 -> 0.15.4
Date: Tue, 24 Sep 2019 21:06:38 +0000
Message-ID: <69364.r292708000@nixpkgs.nixlore.dev>
In-Reply-To: <69364@nixpkgs.nixlore.dev>
References: <69364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69364#pullrequestreview-292708000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (poetry broken on master)
diff LGTM

```
[5 built (2 failed), 95 copied (42.0 MiB), 10.0 MiB DL]
error: build of '/nix/store/w29gj5b8lww70q0yy3y7izb78lmdhv8a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69364
2 package failed to build:
poetry python27Packages.poetry

2 package were build:
python27Packages.pyrsistent python37Packages.pyrsistent
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
