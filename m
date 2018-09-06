From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.9.427.14
Date: Thu, 06 Sep 2018 08:16:54 +0000
Message-ID: <46113.c419006683@nixpkgs.nixlore.dev>
In-Reply-To: <46113@nixpkgs.nixlore.dev>
References: <46113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46113#issuecomment-419006683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46113&attempt_id=bf1b46df-70b7-4f99-bae1-8bb53096aa16)

Attempted: v8_6_x

Partial log (click to expand)
```
 * [new branch]          promise-constructor-override -> origin/promise-constructor-override
 * [new branch]          remove-issafeinteger-followup -> origin/remove-issafeinteger-followup
 * [new branch]          revert-1064-class-fields -> origin/revert-1064-class-fields
 * [new branch]          revert-1141-ArrayIteratorPrototype-next -> origin/revert-1141-ArrayIteratorPrototype-next
 * [new branch]          revert-1150-revert-1064-class-fields -> origin/revert-1150-revert-1064-class-fields
 * [new branch]          revert-1176-1051       -> origin/revert-1176-1051
Switched to a new branch 'fetchgit'
removing `.git'...
cannot build derivation '/nix/store/b14877i7n3vi401wrk3a821gm8ilzar0-v8-6.9.427.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b14877i7n3vi401wrk3a821gm8ilzar0-v8-6.9.427.14.drv' failed
```
