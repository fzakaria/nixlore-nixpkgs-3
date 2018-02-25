From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 0.10.10 -> 0.10.11
Date: Sun, 25 Feb 2018 21:22:23 +0000
Message-ID: <35578.c368345838@nixpkgs.nixlore.dev>
In-Reply-To: <35578@nixpkgs.nixlore.dev>
References: <35578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35578#issuecomment-368345838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35578&attempt_id=56eafc01-85c2-4e8e-90dd-6f16883a7f65)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckipcpg5164k0xfg6w21y0yl9cidl4gh-caddy-0.10.11-bin/bin
patching script interpreter paths in /nix/store/ckipcpg5164k0xfg6w21y0yl9cidl4gh-caddy-0.10.11-bin
checking for references to /build in /nix/store/ckipcpg5164k0xfg6w21y0yl9cidl4gh-caddy-0.10.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/72lyiabi0s3qppillm43a359m7cmwf45-caddy-0.10.11
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/72lyiabi0s3qppillm43a359m7cmwf45-caddy-0.10.11
/nix/store/72lyiabi0s3qppillm43a359m7cmwf45-caddy-0.10.11/share/go/src/github.com/mholt/caddy/dist/init/freebsd/caddy: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/72lyiabi0s3qppillm43a359m7cmwf45-caddy-0.10.11...
/nix/store/ckipcpg5164k0xfg6w21y0yl9cidl4gh-caddy-0.10.11-bin
```
