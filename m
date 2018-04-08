From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: 1.1.0 -> 2.0.0
Date: Sun, 08 Apr 2018 13:30:37 +0000
Message-ID: <38510.c379550804@nixpkgs.nixlore.dev>
In-Reply-To: <38510@nixpkgs.nixlore.dev>
References: <38510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38510#issuecomment-379550804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38510&attempt_id=38025dbc-b812-443a-be39-1a37b80e21e4)

Attempted: nerdfonts

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
mkdir: cannot create directory '/homeless-shelter': Permission denied
cp: target '/homeless-shelter/Library/Fonts/NerdFonts' is not a directory
which: no fc-cache in (/nix/store/my7vvyzksm9yrfj3lf9f60592w5s8zz3-clang-wrapper-5.0.1/bin:/nix/store/fd9mq42lnc59mjs9rxrmi4skyrmjbs11-clang-5.0.1/bin:/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin:/nix/store/2r713ilys766hjyyz6m2kg48mwfypd01-cctools-binutils-darwin-wrapper/bin:/nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin:/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin:/nix/store/g3l56k7v79lfz1xcig5vh1xbhlq93zlv-which-2.21/bin:/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin:/nix/store/b6qxgzk89ypjhdg63alc044d7k04s10p-findutils-4.6.0/bin:/nix/store/qq9kci9glci1vdypcrfc0l2nd6svi4fw-diffutils-3.6/bin:/nix/store/pzfi2q4ib514bdy2sjxlvanwx3y1kvcc-gnused-4.4/bin:/nix/store/8c4jm8cbj6sz638abwggjbkkhk4zbzrw-gnugrep-3.1/bin:/nix/store/bww1nzzzhl1iy3lapd6y6fq3q3dy9c6p-gawk-4.2.1/bin:/nix/store/k9yibbsglfkj44j7sa5ckm7svba9w34n-gnutar-1.30/bin:/nix/store/k0i82075qa9aaysvjgipzz9ss7bfsfkn-gzip-1.9/bin:/nix/store/v6njay495ncfgbklfihb74655xig764r-bzip2-1.0.6.0.1-bin/bin:/nix/store/7acfcfbq338c6jfq03d6xwfqcq4k4g4h-gnumake-4.2.1/bin:/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin:/nix/store/f1a5snmmwb1hl939scihqm66irgy59nr-patch-2.7.6/bin:/nix/store/90zn9d50b3320jbrl26897gavk5c7b71-xz-5.2.3-bin/bin)
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
/nix/store/nnra3brln1zzlsfgvl2v93d0by2vwzhv-nerdfonts-2.0.0
```
