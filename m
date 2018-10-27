From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.12 -> 1.5.13
Date: Sat, 27 Oct 2018 13:50:05 +0000
Message-ID: <49263.c433621998@nixpkgs.nixlore.dev>
In-Reply-To: <49263@nixpkgs.nixlore.dev>
References: <49263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49263#issuecomment-433621998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49263&attempt_id=52f84817-7d13-48da-b8cd-a5d6140e6f96)

Attempted: matio

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 matio.pc '/nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-matio-1.5.13.drv-0/matio-1.5.13'
make[1]: Leaving directory '/private/tmp/nix-build-matio-1.5.13.drv-0/matio-1.5.13'
post-installation fixup
gzipping man pages under /nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13/lib  /nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13/bin
patching script interpreter paths in /nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13
/nix/store/2aqzym98584q429bcz7wb4x47f63s0ab-matio-1.5.13
```
