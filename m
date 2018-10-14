From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sun, 14 Oct 2018 08:40:22 +0000
Message-ID: <47965.c429607143@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429607143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=3cf8e96b-b64c-40f5-ae8f-afe5de5b9513)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/bin/zstd
shrinking /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/lib/libzstd.so.1.3.6
gzipping man pages under /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/lib  /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6
/nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6...
/nix/store/s0cmb15k11r3j33jnfw23a3llgmxikka-zstd-1.3.6
```
