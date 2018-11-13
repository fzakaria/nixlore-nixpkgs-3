From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.4 -> 1.5.1
Date: Tue, 13 Nov 2018 19:11:18 +0000
Message-ID: <50320.c438398760@nixpkgs.nixlore.dev>
In-Reply-To: <50320@nixpkgs.nixlore.dev>
References: <50320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50320#issuecomment-438398760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50320&attempt_id=4b140c64-2437-4baf-acbd-210437b513bc)

Attempted: rubber

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1/lib  /nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1/bin
patching script interpreter paths in /nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1
wrapping `/nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1/bin/rubber'...
wrapping `/nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1/bin/rubber-info'...
wrapping `/nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1/bin/rubber-pipe'...
running install tests
When a test fails, please remove the tmp directory manually.
OK
/nix/store/yssaxiblgmjiwaaf3xmxqbpd7vxw0kw3-rubber-1.5.1
```
