From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mage: init at 1.7.1
Date: Sun, 18 Nov 2018 16:32:57 +0000
Message-ID: <46407.c439705873@nixpkgs.nixlore.dev>
In-Reply-To: <46407@nixpkgs.nixlore.dev>
References: <46407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46407#issuecomment-439705873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46407&attempt_id=2be271d6-e920-4d82-853a-1938e34afd13)

Attempted: mage

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin
shrinking /nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin/bin/mage
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin/bin
patching script interpreter paths in /nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin
checking for references to /build in /nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin...
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/ghz94488wan8z2rarm742lyc7s7w2cmg-mage-1.7.1-bin
```
