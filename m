From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocr: 0.51 -> 0.52
Date: Sat, 10 Nov 2018 00:50:35 +0000
Message-ID: <50095.c437540579@nixpkgs.nixlore.dev>
In-Reply-To: <50095@nixpkgs.nixlore.dev>
References: <50095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50095#issuecomment-437540579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50095&attempt_id=d829471f-e873-4402-a452-79fe56ab233d)

Attempted: gocr

Partial log (click to expand)
```
shrinking /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/bin/gocr
shrinking /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/lib/libPgm2asc.so
shrinking /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/lib/libPgm2asc.0.52.so
gzipping man pages under /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/lib  /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/bin
patching script interpreter paths in /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52
/nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52/bin/gocr.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52...
/nix/store/7cf3mbx7ssw3siqh304w1sl32a4xffga-gocr-0.52
```
