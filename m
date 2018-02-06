From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samtools & htslib: 1.6 -> 1.7
Date: Tue, 06 Feb 2018 14:54:06 +0000
Message-ID: <34668.c363446373@nixpkgs.nixlore.dev>
In-Reply-To: <34668@nixpkgs.nixlore.dev>
References: <34668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34668#issuecomment-363446373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34668&attempt_id=a5321864-f7f0-43d6-9ea4-d701aa487dcc)

Partial log (click to expand)
```
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/psl2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/plot-bamstats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/novo2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/interpolate_sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/export2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/bowtie2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7/bin/blast2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7...
/nix/store/989862swbax6wr37yfi8dd0knj3fq8hs-htslib-1.7
/nix/store/0l3g1yr73xw97lkj7w3nax406hbdwadq-samtools-1.7
```
