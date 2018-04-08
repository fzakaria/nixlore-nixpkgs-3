From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: 9.26.0 -> 9.27.0
Date: Sun, 08 Apr 2018 00:08:01 +0000
Message-ID: <38579.c379508211@nixpkgs.nixlore.dev>
In-Reply-To: <38579@nixpkgs.nixlore.dev>
References: <38579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38579#issuecomment-379508211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38579&attempt_id=ee7a3bbe-a79b-4c89-a690-25b59447cfba)

Attempted: dcraw

Partial log (click to expand)
```
install: line 27: iconv: command not found
installing
install flags: install
make: Nothing to be done for 'install'.
post-installation fixup
gzipping man pages under /nix/store/h1d5h247y6x6h6jiqkpmm5z9bcqi58dq-dcraw-9.27.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1d5h247y6x6h6jiqkpmm5z9bcqi58dq-dcraw-9.27.0/bin
patching script interpreter paths in /nix/store/h1d5h247y6x6h6jiqkpmm5z9bcqi58dq-dcraw-9.27.0
/nix/store/h1d5h247y6x6h6jiqkpmm5z9bcqi58dq-dcraw-9.27.0
```
