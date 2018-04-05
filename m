From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apg: Darwin support
Date: Thu, 05 Apr 2018 17:07:26 +0000
Message-ID: <38466.c379007499@nixpkgs.nixlore.dev>
In-Reply-To: <38466@nixpkgs.nixlore.dev>
References: <38466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38466#issuecomment-379007499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38466&attempt_id=b6649834-82a9-4bcf-b46d-252ac3773dc6)

Attempted: apg

Partial log (click to expand)
```
./install-sh -c -m 0755 ./apgbfm /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/bin; \
./install-sh -c -m 0444 ./doc/man/apgbfm.1 /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/man/man1; \
fi
post-installation fixup
moving /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/man to /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/share/man
gzipping man pages under /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b/bin
patching script interpreter paths in /nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b
/nix/store/dvmk1nygh1apw2x5hfwwn7qw2xq3jbga-apg-2.3.0b
```
