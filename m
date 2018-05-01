From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.7 -> 3.3.8
Date: Tue, 01 May 2018 08:11:45 +0000
Message-ID: <39800.c385621973@nixpkgs.nixlore.dev>
In-Reply-To: <39800@nixpkgs.nixlore.dev>
References: <39800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39800#issuecomment-385621973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39800&attempt_id=13f51240-0d70-4f7f-9881-831f10de1409)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/bin/arangoexport
shrinking /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/bin/arangodump
shrinking /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/bin/arangobench
gzipping man pages under /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/bin  /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/sbin
patching script interpreter paths in /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8
checking for references to /build in /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8...
moving /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/sbin/* to /nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8/bin
/nix/store/wb588riw3bb0s4wlffr0ppxvn6i1cdyh-arangodb-3.3.8
```
