From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 9.2.0 -> 12.2.2
Date: Sat, 17 Feb 2018 10:49:56 +0000
Message-ID: <33894.c366433086@nixpkgs.nixlore.dev>
In-Reply-To: <33894@nixpkgs.nixlore.dev>
References: <33894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33894#issuecomment-366433086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33894&attempt_id=29657cf0-0fdb-4f50-8188-a80c0477ec4d)

Partial log (click to expand)
```
remote: Total 257 (delta 43), reused 82 (delta 10), pack-reused 0
Receiving objects: 100% (257/257), 697.92 KiB | 11.26 MiB/s, done.
Resolving deltas: 100% (43/43), done.
From https://github.com/facebook/zstd
 * branch            refs/pull/484/head -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
cannot build derivation '/nix/store/7a9c0pkgx7sxrfnbjlpkrw0q28ry8d9z-ceph-12.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4iyilmysdm0wjy7p1d54bzflg9jql709-bareos-15.2.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/4iyilmysdm0wjy7p1d54bzflg9jql709-bareos-15.2.4.drv', '/nix/store/7a9c0pkgx7sxrfnbjlpkrw0q28ry8d9z-ceph-12.2.2.drv' failed
```
