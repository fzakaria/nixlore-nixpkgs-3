From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.7 -> 0.4.9
Date: Mon, 19 Nov 2018 11:19:55 +0000
Message-ID: <50706.c439859382@nixpkgs.nixlore.dev>
In-Reply-To: <50706@nixpkgs.nixlore.dev>
References: <50706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50706#issuecomment-439859382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50706&attempt_id=0719e7f8-6aec-4b44-ab3f-00a42a145f1f)

Attempted: libp11

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9
shrinking /nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9/nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9/lib/libp11.so.2.5.1
shrinking /nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9/nix/store/h6dy3r26x25gg3ng1xndnm46asgrkjp4-openssl-1.0.2p/lib/engines/pkcs11.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9
checking for references to /build in /nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9...
/nix/store/vnd828hqj47d3lfhbxj79449czkkgj0m-libp11-0.4.9
```
