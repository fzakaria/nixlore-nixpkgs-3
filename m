From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitetris: init at 0.57.2
Date: Mon, 27 Aug 2018 18:27:40 +0000
Message-ID: <45672.c416321824@nixpkgs.nixlore.dev>
In-Reply-To: <45672@nixpkgs.nixlore.dev>
References: <45672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45672#issuecomment-416321824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45672&attempt_id=203a0dae-54de-4940-9d8b-e15fb892fbbc)

Attempted: vitetris

Partial log (click to expand)
```
You may also wish to create the system-wide highscore file
with "make install-hiscores".
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2
shrinking /nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2/bin/tetris
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2/bin
patching script interpreter paths in /nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2
checking for references to /build in /nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2...
/nix/store/yb95qnp9mbgwdwajdl6c2vrrkg901ay5-vitetris-0.57.2
```
