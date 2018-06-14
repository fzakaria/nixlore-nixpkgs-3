From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.2 -> 1.8.3 (for CVE-2018-0495)
Date: Thu, 14 Jun 2018 09:09:39 +0000
Message-ID: <41981.c397226748@nixpkgs.nixlore.dev>
In-Reply-To: <41981@nixpkgs.nixlore.dev>
References: <41981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41981#issuecomment-397226748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41981&attempt_id=6c59d99b-ea14-45a8-bdfd-b1d2731dd6d7)

Attempted: libgcrypt

Partial log (click to expand)
```
gzipping man pages under /nix/store/47nfsdxz25qw1mp67ks97llrs05r1vr8-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/47nfsdxz25qw1mp67ks97llrs05r1vr8-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/47nfsdxz25qw1mp67ks97llrs05r1vr8-libgcrypt-1.8.3-dev
/nix/store/47nfsdxz25qw1mp67ks97llrs05r1vr8-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/xs6bklcdv4f0ph4kivbzfn15alc2wx38-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/47nfsdxz25qw1mp67ks97llrs05r1vr8-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3cja1c0xmrpcyw73glv3q96kagxiqg6j-libgcrypt-1.8.3-info
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3cja1c0xmrpcyw73glv3q96kagxiqg6j-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/3cja1c0xmrpcyw73glv3q96kagxiqg6j-libgcrypt-1.8.3-info...
```
