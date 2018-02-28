From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phraseapp-client: 1.4.5 -> 1.6.0
Date: Wed, 28 Feb 2018 02:56:31 +0000
Message-ID: <35961.c369104647@nixpkgs.nixlore.dev>
In-Reply-To: <35961@nixpkgs.nixlore.dev>
References: <35961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35961#issuecomment-369104647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35961&attempt_id=bb533ed1-10d6-4ac1-b7ed-9804ea87ab22)

Partial log (click to expand)
```
shrinking /nix/store/az4qq1mvxnr766djymjci1vv6rlz97k7-phraseapp-client-1.6.0-bin/bin/phraseapp-client
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/az4qq1mvxnr766djymjci1vv6rlz97k7-phraseapp-client-1.6.0-bin/bin 
patching script interpreter paths in /nix/store/az4qq1mvxnr766djymjci1vv6rlz97k7-phraseapp-client-1.6.0-bin
checking for references to /tmp/nix-build-phraseapp-client-1.6.0.drv-0 in /nix/store/az4qq1mvxnr766djymjci1vv6rlz97k7-phraseapp-client-1.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/ym2xv2ryzs0w2h67qhy3kn77bd3069w6-phraseapp-client-1.6.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ym2xv2ryzs0w2h67qhy3kn77bd3069w6-phraseapp-client-1.6.0
checking for references to /tmp/nix-build-phraseapp-client-1.6.0.drv-0 in /nix/store/ym2xv2ryzs0w2h67qhy3kn77bd3069w6-phraseapp-client-1.6.0...
/nix/store/az4qq1mvxnr766djymjci1vv6rlz97k7-phraseapp-client-1.6.0-bin
```
