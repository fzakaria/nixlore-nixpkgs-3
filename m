From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.19.0 -> 1.19.1
Date: Mon, 22 Oct 2018 23:15:44 +0000
Message-ID: <48808.c432024459@nixpkgs.nixlore.dev>
In-Reply-To: <48808@nixpkgs.nixlore.dev>
References: <48808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48808#issuecomment-432024459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48808&attempt_id=f2abac8a-4c5c-4f7f-956b-e455ebfdf833)

Attempted: love

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2
shrinking /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2/bin/love
shrinking /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2/lib/liblove.so.0.0.0
gzipping man pages under /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2/lib  /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2/bin
patching script interpreter paths in /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2
checking for references to /build in /nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2...
/nix/store/wa9xdzr9c28dxq3jxi63k33c71q73jps-love-0.10.2
```
