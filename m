From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47.1 -> 0.49.2
Date: Sun, 28 Oct 2018 19:01:46 +0000
Message-ID: <49178.c433732056@nixpkgs.nixlore.dev>
In-Reply-To: <49178@nixpkgs.nixlore.dev>
References: <49178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49178#issuecomment-433732056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49178&attempt_id=4fba420d-6ba3-43ef-8baf-3df62e256ea3)

Attempted: hugo

Partial log (click to expand)
```
Receiving objects: 100% (534/534), 5.68 MiB | 8.04 MiB/s, done.
Resolving deltas: 100% (41/41), done.
From https://go.googlesource.com/text
 * tag               v0.3.0     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
100 18.8M    0 18.8M    0     0  16.3M      0 --:--:--  0:00:01 --:--:-- 13.0M
unpacking source archive /build/v0.49.2.tar.gz
cannot build derivation '/nix/store/rr0blpsq8sg1l7hcvyrlxnpcagqk6gfd-hugo-0.49.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rr0blpsq8sg1l7hcvyrlxnpcagqk6gfd-hugo-0.49.2.drv' failed
```
