From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: 1.7 -> 1.8
Date: Tue, 10 Apr 2018 20:37:49 +0000
Message-ID: <38701.c380238594@nixpkgs.nixlore.dev>
In-Reply-To: <38701@nixpkgs.nixlore.dev>
References: <38701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38701#issuecomment-380238594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38701&attempt_id=8c9c30af-0310-455b-8072-55c964f35d7a)

Attempted: samtools

Partial log (click to expand)
```
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/sam2vcf.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/psl2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/plot-bamstats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/novo2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/interpolate_sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/export2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/bowtie2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8/bin/blast2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8...
/nix/store/zv2ixlz59xm9l6w10656a83qnkvprrdw-samtools-1.8
```
