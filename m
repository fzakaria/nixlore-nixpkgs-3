From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: pass --datapath in the wrapper
Date: Fri, 30 Mar 2018 22:39:08 +0000
Message-ID: <38152.c377639128@nixpkgs.nixlore.dev>
In-Reply-To: <38152@nixpkgs.nixlore.dev>
References: <38152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38152#issuecomment-377639128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38152&attempt_id=c184aae1-82a4-4aaa-930d-0113c63802d2)

Attempted: gmtp

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-gmtp-1.3.11.drv-0/gmtp-1.3.11'
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11/bin/gmtp
shrinking RPATHs of ELF executables and libraries in /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11
shrinking /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11/bin/.gmtp-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11/bin
patching script interpreter paths in /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11
checking for references to /tmp/nix-build-gmtp-1.3.11.drv-0 in /nix/store/m5ir8jnyjhfjsjl1zzlw15v7p87n1gdd-gmtp-1.3.11...
```
