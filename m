From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.0 -> 3.6.1
Date: Wed, 18 Jul 2018 15:54:23 +0000
Message-ID: <43741.c405981618@nixpkgs.nixlore.dev>
In-Reply-To: <43741@nixpkgs.nixlore.dev>
References: <43741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43741#issuecomment-405981618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43741&attempt_id=98b34e14-88e0-43b0-be5d-076bd3700c13)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/lib/libpci.so.3.6.1
shrinking /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/sbin/setpci
shrinking /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/sbin/lspci
gzipping man pages under /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/lib  /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/sbin
patching script interpreter paths in /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1
checking for references to /build in /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1...
moving /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/sbin/* to /nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1/bin
/nix/store/qbgnkvglknj1wdwvj4h0sngg956xqxw8-pciutils-3.6.1
```
