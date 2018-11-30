From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandi-cli: 0.19 -> 1.3
Date: Fri, 30 Nov 2018 21:29:44 +0000
Message-ID: <51284.c443345398@nixpkgs.nixlore.dev>
In-Reply-To: <51284@nixpkgs.nixlore.dev>
References: <51284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51284#issuecomment-443345398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51284&attempt_id=ad21bcd2-0101-4024-93ce-f99311104b38)

Attempted: gandi-cli

Partial log (click to expand)
```
Successfully installed gandi.cli-1.3
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3/lib  /nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3/bin
patching script interpreter paths in /nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3
checking for references to /build/ in /nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3...
wrapping `/nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3/bin/gandi'...
/nix/store/ssaf20232if6lym2qp2zr52qzv0ka2pk-gandi-cli-1.3
```
