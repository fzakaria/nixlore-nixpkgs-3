From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.xdis: 4.0.4 -> 4.1.2
Date: Mon, 04 Nov 2019 16:46:05 +0000
Message-ID: <72644.r311206018@nixpkgs.nixlore.dev>
In-Reply-To: <72644@nixpkgs.nixlore.dev>
References: <72644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72644#pullrequestreview-311206018
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)
diff LGTM

```
[4 built (1 failed), 3 copied (2.3 MiB), 1.1 MiB DL]
error: build of '/nix/store/3fmqbpmgqzdb7kjy3d95swvpzksnl000-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72644
1 package failed to build:
python38Packages.uncompyle6

3 package were build:
python37Packages.uncompyle6 python37Packages.xdis python38Packages.xdis
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
