From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.8.0 -> 1.8.1
Date: Sat, 27 Oct 2018 13:20:39 +0000
Message-ID: <49246.c433619690@nixpkgs.nixlore.dev>
In-Reply-To: <49246@nixpkgs.nixlore.dev>
References: <49246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49246#issuecomment-433619690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49246&attempt_id=84d5ab96-abbb-4b99-97ce-e9e8d445a503)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkfaya399d8pi2n0myzzhpf3lrxl5f84-unbound-1.8.1-lib/lib
patching script interpreter paths in /nix/store/rkfaya399d8pi2n0myzzhpf3lrxl5f84-unbound-1.8.1-lib
checking for references to /build in /nix/store/rkfaya399d8pi2n0myzzhpf3lrxl5f84-unbound-1.8.1-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/ik4157l61f6c5xj28hrxkppc1vfb3lyr-unbound-1.8.1-man
gzipping man pages under /nix/store/ik4157l61f6c5xj28hrxkppc1vfb3lyr-unbound-1.8.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ik4157l61f6c5xj28hrxkppc1vfb3lyr-unbound-1.8.1-man
checking for references to /build in /nix/store/ik4157l61f6c5xj28hrxkppc1vfb3lyr-unbound-1.8.1-man...
/nix/store/8ihxhg47nn6dyi0d7zb4kj0608bfw077-unbound-1.8.1
```
