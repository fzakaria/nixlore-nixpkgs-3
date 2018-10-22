From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.6 -> 1.3.7
Date: Mon, 22 Oct 2018 22:30:40 +0000
Message-ID: <48846.c432014073@nixpkgs.nixlore.dev>
In-Reply-To: <48846@nixpkgs.nixlore.dev>
References: <48846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48846#issuecomment-432014073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48846&attempt_id=0b252433-0888-4fe7-94f6-afd73828ea84)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/bin/zstd
shrinking /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/lib/libzstd.so.1.3.7
gzipping man pages under /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/lib  /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/bin
patching script interpreter paths in /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7
/nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7...
/nix/store/0p865jmkhgpj3fhciywvmp6m7yf5wz0r-zstd-1.3.7
```
