From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pan: update 0.139 -> 0.144, fix crash on startup, dep and feature wrangling.
Date: Wed, 21 Mar 2018 13:39:12 +0000
Message-ID: <37561.c374939347@nixpkgs.nixlore.dev>
In-Reply-To: <37561@nixpkgs.nixlore.dev>
References: <37561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37561#issuecomment-374939347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37561&attempt_id=8ca05423-a0dd-4960-8aab-6d491f5d3e3f)

Attempted: pan

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144
shrinking /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144/bin/.pan-wrapped
gzipping man pages under /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144/bin
patching script interpreter paths in /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144
checking for references to /build in /nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144...
/nix/store/va87r9m1z8wx54hnh0b0gkcwn4p0pr9j-pan-0.144
```
