From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mu: fix build for `withMug = true`
Date: Mon, 22 Oct 2018 21:04:14 +0000
Message-ID: <48830.c431985527@nixpkgs.nixlore.dev>
In-Reply-To: <48830@nixpkgs.nixlore.dev>
References: <48830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48830#issuecomment-431985527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48830&attempt_id=42336099-4a68-4665-a589-aedce8561cac)

Attempted: mu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0
shrinking /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0/bin/mu
gzipping man pages under /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0/bin
patching script interpreter paths in /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0
checking for references to /build in /nix/store/6mm41xcxvj6prbs6x8w8w1plx80kw2xy-mu-1.0...
```
