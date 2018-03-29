From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptex: 2.1.28 -> 2.1.33
Date: Thu, 29 Mar 2018 18:59:23 +0000
Message-ID: <38062.c377338212@nixpkgs.nixlore.dev>
In-Reply-To: <38062@nixpkgs.nixlore.dev>
References: <38062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38062#issuecomment-377338212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38062&attempt_id=0c6fa10c-d9d5-4ce9-976a-e1dde705be29)

Attempted: ptex

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ik3spp3zyxgxkhcf5fq3ckv4n9dpbzbr-ptex-2.1.33
checking for references to /build in /nix/store/ik3spp3zyxgxkhcf5fq3ckv4n9dpbzbr-ptex-2.1.33...
shrinking RPATHs of ELF executables and libraries in /nix/store/7w6jk7h8p22arsxc0f8lxi9g4zfr15kk-ptex-2.1.33-lib
shrinking /nix/store/7w6jk7h8p22arsxc0f8lxi9g4zfr15kk-ptex-2.1.33-lib/lib/libPtex.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7w6jk7h8p22arsxc0f8lxi9g4zfr15kk-ptex-2.1.33-lib/lib
patching script interpreter paths in /nix/store/7w6jk7h8p22arsxc0f8lxi9g4zfr15kk-ptex-2.1.33-lib
checking for references to /build in /nix/store/7w6jk7h8p22arsxc0f8lxi9g4zfr15kk-ptex-2.1.33-lib...
/nix/store/hw9snwzg6d6l48d5d6gsbysikldvlsm5-ptex-2.1.33-bin
```
