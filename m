From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i7z: do not build the GUI by default
Date: Tue, 15 May 2018 04:54:10 +0000
Message-ID: <40540.c389042382@nixpkgs.nixlore.dev>
In-Reply-To: <40540@nixpkgs.nixlore.dev>
References: <40540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40540#issuecomment-389042382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40540&attempt_id=dbd928e9-2707-45ac-83f7-cc39917e19d3)

Attempted: i7z

Partial log (click to expand)
```
install -m 0644 README.txt put_cores_offline.sh put_cores_online.sh MAKEDEV-cpuid-msr /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2/share/doc/i7z/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2
shrinking /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2/bin/i7z
gzipping man pages under /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2/share/man/
/nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2/bin
patching script interpreter paths in /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2
checking for references to /build in /nix/store/hraw23hp60gwxli1d58dfybk47x1g6wq-i7z-0.27.2...
```
