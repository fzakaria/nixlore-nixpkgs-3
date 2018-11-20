From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atari800: 3.1.0 -> 4.0.0
Date: Tue, 20 Nov 2018 02:30:50 +0000
Message-ID: <50816.c440114986@nixpkgs.nixlore.dev>
In-Reply-To: <50816@nixpkgs.nixlore.dev>
References: <50816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50816#issuecomment-440114986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50816&attempt_id=0610a38e-11c6-41d9-b086-43c1199578e4)

Attempted: atari800

Partial log (click to expand)
```
/nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 ../DOC/NEWS    /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0/share/doc/atari800/NEWS
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0
shrinking /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0/bin/atari800
gzipping man pages under /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0/bin
patching script interpreter paths in /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0
checking for references to /build in /nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0...
/nix/store/ah0ksavy1gblcg6y2z88d9bzy2xyaiqz-atari800-4.0.0
```
