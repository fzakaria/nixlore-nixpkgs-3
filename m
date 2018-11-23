From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: 2.14.0 -> 2.15.0
Date: Fri, 23 Nov 2018 07:14:25 +0000
Message-ID: <50941.c441168493@nixpkgs.nixlore.dev>
In-Reply-To: <50941@nixpkgs.nixlore.dev>
References: <50941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50941#issuecomment-441168493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50941&attempt_id=3c44a347-9e9f-4604-a1b8-9e3757bf6841)

Attempted: timidity

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0/man to /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0
shrinking /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0/bin/timidity
gzipping man pages under /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0/bin
patching script interpreter paths in /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0
checking for references to /build in /nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0...
/nix/store/v3mvvsmm8wxklyihkksa510hw9hv8lpc-timidity-2.15.0
```
