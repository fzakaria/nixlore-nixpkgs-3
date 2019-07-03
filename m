From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.1.29 -> 2.1.32
Date: Wed, 03 Jul 2019 01:22:47 +0000
Message-ID: <64211.r257221198@nixpkgs.nixlore.dev>
In-Reply-To: <64211@nixpkgs.nixlore.dev>
References: <64211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64211#pullrequestreview-257221198
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64211` passes
diff LGTM
binary/script works

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64211
1 package were build:
tautulli
```
```
./results/tautulli/bin/tautulli --help
usage: Tautulli.py [-h] [-v] [-q] [-d] [-p PORT] [--dev] [--datadir DATADIR]
                   [--config CONFIG] [--nolaunch] [--pidfile PIDFILE]
                   [--nofork]

A Python based monitoring and tracking tool for Plex Media Server.
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
