From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.33 -> 10.0.34
Date: Tue, 12 Jun 2018 20:10:30 +0000
Message-ID: <41899.c396717454@nixpkgs.nixlore.dev>
In-Reply-To: <41899@nixpkgs.nixlore.dev>
References: <41899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41899#issuecomment-396717454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41899&attempt_id=1fb4d365-6f90-428c-aef7-67c8d695a01c)

Attempted: tinc

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-tinc-1.0.34.drv-0/tinc-1.0.34'
make[1]: Leaving directory '/private/tmp/nix-build-tinc-1.0.34.drv-0/tinc-1.0.34'
post-installation fixup
gzipping man pages under /nix/store/gl192l8r6v63fzn78dy1w2093g4l768f-tinc-1.0.34/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gl192l8r6v63fzn78dy1w2093g4l768f-tinc-1.0.34/sbin
patching script interpreter paths in /nix/store/gl192l8r6v63fzn78dy1w2093g4l768f-tinc-1.0.34
moving /nix/store/gl192l8r6v63fzn78dy1w2093g4l768f-tinc-1.0.34/sbin/* to /nix/store/gl192l8r6v63fzn78dy1w2093g4l768f-tinc-1.0.34/bin
```
