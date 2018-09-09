From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.6.0 -> 0.6.1
Date: Sun, 09 Sep 2018 14:00:33 +0000
Message-ID: <46386.c419717939@nixpkgs.nixlore.dev>
In-Reply-To: <46386@nixpkgs.nixlore.dev>
References: <46386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46386#issuecomment-419717939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46386&attempt_id=e8e5d0ec-1b0c-46e3-b099-ea502393226e)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1
shrinking /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1/bin
patching script interpreter paths in /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1
checking for references to /build in /nix/store/wn2cpan848k3syg5zd4ghjcq0zsgiifr-sequeler-0.6.1...
```
