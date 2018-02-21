From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.8.0 -> 0.8.1
Date: Wed, 21 Feb 2018 18:43:14 +0000
Message-ID: <35283.c367428154@nixpkgs.nixlore.dev>
In-Reply-To: <35283@nixpkgs.nixlore.dev>
References: <35283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35283#issuecomment-367428154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35283&attempt_id=ffc91570-473e-4e80-a372-d8a8533b4ef8)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1/man to /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1
shrinking /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1/bin/rg
gzipping man pages under /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1/bin 
patching script interpreter paths in /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1
checking for references to /tmp/nix-build-ripgrep-0.8.1.drv-0 in /nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1...
/nix/store/3wa9rsfyjihylrqrayz8gpl607dx29z5-ripgrep-0.8.1
```
