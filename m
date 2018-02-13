From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: init at 18.01.00
Date: Tue, 13 Feb 2018 23:04:03 +0000
Message-ID: <34877.c365435763@nixpkgs.nixlore.dev>
In-Reply-To: <34877@nixpkgs.nixlore.dev>
References: <34877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34877#issuecomment-365435763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34877&attempt_id=d50aff90-12bd-4ce7-8b41-907d50a71a59)

Partial log (click to expand)
```
shrinking /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/bin/fwts
shrinking /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/lib  /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00/bin 
patching script interpreter paths in /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00
checking for references to /tmp/nix-build-fwts-18.01.00.drv-0 in /nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00...
/nix/store/f1nil4dwf4ycgwhylx67id1c1pwz116f-fwts-18.01.00
```
