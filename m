From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sat, 25 Aug 2018 15:26:03 +0000
Message-ID: <45623.c415976763@nixpkgs.nixlore.dev>
In-Reply-To: <45623@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#issuecomment-415976763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45623&attempt_id=66b3f791-75c0-4086-8263-1499b7982b5c)

Attempted: xkbd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18
shrinking /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18/bin/xkbd
gzipping man pages under /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18/bin
patching script interpreter paths in /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18
checking for references to /build in /nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18...
/nix/store/xk2pnin7z9yshf33rs8s7kb7qp1nzyhn-xkbd-0.8.18
```
