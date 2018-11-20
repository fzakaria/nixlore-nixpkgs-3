From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Tue, 20 Nov 2018 01:50:29 +0000
Message-ID: <50741.c440107300@nixpkgs.nixlore.dev>
In-Reply-To: <50741@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#issuecomment-440107300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50741&attempt_id=0b8aaf47-b4cb-4d93-a75b-9c2dd61e7d4b)

Attempted: gambit, gerbil, gambit-unstable, gerbil-unstable

Partial log (click to expand)
```
... compile loader db/_lmdb
... compile db/lmdb
... compile foreign db/_leveldb
... copy ssi db/_leveldb
... compile loader db/_leveldb
... compile db/leveldb
[*] Building gerbil languages
... compile scheme/stubs
building of '/nix/store/j543hv6wbmqcwqwxz6xz240wfhnkjlag-gerbil-unstable-2018-11-19.drv' timed out after 3600 seconds
error: build of '/nix/store/j543hv6wbmqcwqwxz6xz240wfhnkjlag-gerbil-unstable-2018-11-19.drv', '/nix/store/pbgh330y1118n74n5nggck02lhajf9an-gerbil-0.14.drv' failed
```
