From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkwm: init at 2.0.9
Date: Mon, 10 Sep 2018 04:03:01 +0000
Message-ID: <46461.c419781178@nixpkgs.nixlore.dev>
In-Reply-To: <46461@nixpkgs.nixlore.dev>
References: <46461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46461#issuecomment-419781178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46461&attempt_id=bba81745-7803-40e5-a4ad-83e5951c7573)

Attempted: deepin.dtkwm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9
shrinking /nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9/lib/libdtkwm.so.2.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9/lib
patching script interpreter paths in /nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9
checking for references to /build in /nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/774jjqbgh56x3q02s7jm817jb359xp11-dtkwm-2.0.9
```
