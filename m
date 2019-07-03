From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 7.2.2 -> 7.3.0
Date: Wed, 03 Jul 2019 00:57:57 +0000
Message-ID: <64190.r257216608@nixpkgs.nixlore.dev>
In-Reply-To: <64190@nixpkgs.nixlore.dev>
References: <64190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64190#pullrequestreview-257216608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64190` passes
diff LGTM
binary works

```
[3 built, 13 copied (11.3 MiB), 2.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64190
1 package were build:
renpy
```
```
./results/renpy/bin/renpy --help
usage: renpy.py [--savedir DIRECTORY] [--trace LEVEL] [--version] [--compile]
                [--keep-orphan-rpyc] [--json-dump FILE] [--json-dump-private]
                [--json-dump-common] [-h] [--profile-display]
                [--debug-image-cache] [--warp WARP]
                [basedir] [command]

The Ren'Py visual novel engine.
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
