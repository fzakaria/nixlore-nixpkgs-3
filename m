From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sound-juicer: fix build
Date: Tue, 04 Sep 2018 19:14:37 +0000
Message-ID: <46051.c418485180@nixpkgs.nixlore.dev>
In-Reply-To: <46051@nixpkgs.nixlore.dev>
References: <46051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46051#issuecomment-418485180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46051&attempt_id=f40f59f5-8a9e-4709-b1a9-2cffaaf2384e)

Attempted: sound-juicer

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1/bin/sound-juicer
shrinking RPATHs of ELF executables and libraries in /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1
shrinking /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1/bin/.sound-juicer-wrapped
gzipping man pages under /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1/bin
patching script interpreter paths in /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1
checking for references to /build in /nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1...
/nix/store/gzndvs3jzzh0zcnd8ks6zfg9gzs3y5rb-sound-juicer-3.16.1
```
