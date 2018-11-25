From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable custom sounds
Date: Sun, 25 Nov 2018 16:32:04 +0000
Message-ID: <51031.c441453305@nixpkgs.nixlore.dev>
In-Reply-To: <51031@nixpkgs.nixlore.dev>
References: <51031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51031#issuecomment-441453305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51031&attempt_id=a7733960-b6c5-4f07-935c-ffc209acf648)

Attempted: crack_attack

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14/man to /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14
shrinking /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14/bin/crack-attack
gzipping man pages under /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14/bin
patching script interpreter paths in /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14
checking for references to /build in /nix/store/ia500nl9gxdnvj9nqp2szmmqp8djn69c-crack-attack-1.1.14...
```
