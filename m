From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 23:10:25 +0000
Message-ID: <43267.c403648053@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403648053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=6dca96c7-bf41-4749-9b6a-dc3030c2de97)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/sbin/setpci
shrinking /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/sbin/lspci
shrinking /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/lib/libpci.so.3.6.0
gzipping man pages under /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/lib  /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/sbin
patching script interpreter paths in /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0
checking for references to /build in /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0...
moving /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/sbin/* to /nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0/bin
/nix/store/krkqpbpyd8i70bdvip4w0isn9x56p5f2-pciutils-3.6.0
```
