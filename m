From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 17:04:07 +0000
Message-ID: <46635.c421422512@nixpkgs.nixlore.dev>
In-Reply-To: <46635@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#issuecomment-421422512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46635&attempt_id=d2a84485-b9c2-46bf-af69-869e3eda22e2)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/sbin/nbd-client
shrinking /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/bin/nbd-trdump
shrinking /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/bin/nbd-server
gzipping man pages under /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/bin  /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/sbin
patching script interpreter paths in /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18
checking for references to /build in /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18...
moving /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/sbin/* to /nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18/bin
/nix/store/wi92y3ynninv6g86qbmgap2mw4i4njcn-nbd-3.18
```
