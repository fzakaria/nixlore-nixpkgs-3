From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.6 -> 18.7
Date: Thu, 06 Sep 2018 18:59:36 +0000
Message-ID: <46184.c419205541@nixpkgs.nixlore.dev>
In-Reply-To: <46184@nixpkgs.nixlore.dev>
References: <46184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46184#issuecomment-419205541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46184&attempt_id=4d5a04bb-53e6-4ae4-959d-6f9ff1057022)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7
shrinking /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7/bin/snd
gzipping man pages under /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7/bin
patching script interpreter paths in /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7
checking for references to /build in /nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7...
/nix/store/dza7f9w0yrdgmvdsqz5bbrpwfrxli569-snd-18.7
```
