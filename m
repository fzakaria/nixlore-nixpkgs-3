From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianobar: 2016.06.02 -> 2018.06.22
Date: Sat, 01 Sep 2018 19:15:53 +0000
Message-ID: <45913.c417881092@nixpkgs.nixlore.dev>
In-Reply-To: <45913@nixpkgs.nixlore.dev>
References: <45913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45913#issuecomment-417881092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45913&attempt_id=42ad0f29-2fff-4312-b052-e17437976038)

Attempted: pianobar

Partial log (click to expand)
```
install -m644 contrib/pianobar.1 /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22
shrinking /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22/bin/pianobar
gzipping man pages under /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22/bin
patching script interpreter paths in /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22
checking for references to /build in /nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22...
/nix/store/gnilx195gx3n4yv6vb1b1f85ii5hfa53-pianobar-2018.06.22
```
