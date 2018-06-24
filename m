From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: fix build with Qt 5.11, fix desktop icon
Date: Sun, 24 Jun 2018 22:57:12 +0000
Message-ID: <42432.c399795090@nixpkgs.nixlore.dev>
In-Reply-To: <42432@nixpkgs.nixlore.dev>
References: <42432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42432#issuecomment-399795090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42432&attempt_id=70d6f113-875f-4b17-acbe-e58fef2b7556)

Attempted: multimc

Partial log (click to expand)
```
Resolving deltas: 100% (292/292), done.
From https://github.com/MultiMC/MultiMC5
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'depends/libnbtplusplus' (https://github.com/MultiMC/libnbtplusplus.git) registered for path 'libraries/libnbtplusplus'
Submodule 'libraries/quazip' (https://github.com/MultiMC/quazip.git) registered for path 'libraries/quazip'
error: key does not contain a section: .url
builder for '/nix/store/k2fx5w7a8ix6raxmmpkf2ikrb5zzv482-source.drv' failed with exit code 1
cannot build derivation '/nix/store/plnjfrbaib63bwi2sdvp6gma2kf1f5sb-multimc-unstable-2018-06-04.drv': 1 dependencies couldn't be built
error: build of '/nix/store/plnjfrbaib63bwi2sdvp6gma2kf1f5sb-multimc-unstable-2018-06-04.drv' failed
```
