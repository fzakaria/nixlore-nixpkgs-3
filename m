From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocr: 0.50 -> 0.51
Date: Thu, 08 Mar 2018 20:42:47 +0000
Message-ID: <36563.c371617812@nixpkgs.nixlore.dev>
In-Reply-To: <36563@nixpkgs.nixlore.dev>
References: <36563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36563#issuecomment-371617812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36563&attempt_id=24538bad-e11b-4c08-a7b5-ef0985756f3e)

Partial log (click to expand)
```
shrinking /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/lib/libPgm2asc.0.51.so
shrinking /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/lib/libPgm2asc.so
shrinking /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/bin/gocr
gzipping man pages under /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/lib  /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/bin 
patching script interpreter paths in /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51
/nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51/bin/gocr.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gocr-0.51.drv-0 in /nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51...
/nix/store/6mm4a7nrr7ahv7wc47c137f28frhkrm5-gocr-0.51
```
