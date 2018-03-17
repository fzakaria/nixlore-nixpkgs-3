From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayer: 1.1.7 -> 1.1.8
Date: Sat, 17 Mar 2018 15:24:53 +0000
Message-ID: <37178.c373928369@nixpkgs.nixlore.dev>
In-Reply-To: <37178@nixpkgs.nixlore.dev>
References: <37178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37178#issuecomment-373928369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37178&attempt_id=dafe37e7-ce93-421e-b732-266701829951)

Attempted: trayer

Partial log (click to expand)
```
install -m 755 trayer /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8/bin
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8
shrinking /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8/bin/trayer
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8/bin
patching script interpreter paths in /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8
checking for references to /build in /nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8...
/nix/store/cl0bcjn1c631hf4fdwp931n5hyljrszz-trayer-1.1.8
```
