From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Wed, 15 Aug 2018 22:26:43 +0000
Message-ID: <45090.c413358552@nixpkgs.nixlore.dev>
In-Reply-To: <45090@nixpkgs.nixlore.dev>
References: <45090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45090#issuecomment-413358552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45090&attempt_id=448f6cb7-2e17-4122-a39a-526741885454)

Attempted: samba

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgda0kd93gy84jl7n0dljznlx6z2yv3k-samba-4.7.9-dev/lib
patching script interpreter paths in /nix/store/hgda0kd93gy84jl7n0dljznlx6z2yv3k-samba-4.7.9-dev
checking for references to /build in /nix/store/hgda0kd93gy84jl7n0dljznlx6z2yv3k-samba-4.7.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lm796jbmv3jssanvvd70s5ymfnsi8brs-samba-4.7.9-man
gzipping man pages under /nix/store/lm796jbmv3jssanvvd70s5ymfnsi8brs-samba-4.7.9-man/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lm796jbmv3jssanvvd70s5ymfnsi8brs-samba-4.7.9-man
checking for references to /build in /nix/store/lm796jbmv3jssanvvd70s5ymfnsi8brs-samba-4.7.9-man...
/nix/store/16wm5zh5chzcrn6h5vkv1zgzr74zz5sn-samba-4.7.9
```
