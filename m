From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.1.5 -> 7.2.0
Date: Tue, 10 Apr 2018 22:03:55 +0000
Message-ID: <38703.c380262307@nixpkgs.nixlore.dev>
In-Reply-To: <38703@nixpkgs.nixlore.dev>
References: <38703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38703#issuecomment-380262307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38703&attempt_id=d4dc8e61-9ad4-4e2d-a462-a5364b739066)

Attempted: offlineimap

Partial log (click to expand)
```
a2x: chdir /private/tmp/nix-build-offlineimap-7.2.0.drv-0/source/docs
a2x: deleting /private/tmp/nix-build-offlineimap-7.2.0.drv-0/source/docs/offlineimapui.xml
make: Leaving directory '/private/tmp/nix-build-offlineimap-7.2.0.drv-0/source/docs'
post-installation fixup
gzipping man pages under /nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0/lib  /nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0/bin
patching script interpreter paths in /nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0
wrapping `/nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0/bin/offlineimap'...
/nix/store/c8xwxrinvr9zr5l2vyzk1gmzz94yhk3s-offlineimap-7.2.0
```
