From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: 1.7 -> 1.8
Date: Tue, 10 Apr 2018 20:37:01 +0000
Message-ID: <38701.c380238318@nixpkgs.nixlore.dev>
In-Reply-To: <38701@nixpkgs.nixlore.dev>
References: <38701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38701#issuecomment-380238318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38701&attempt_id=0f6ca9eb-c44a-4680-9638-e643df5879e7)

Attempted: samtools

Partial log (click to expand)
```
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/blast2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/zoom2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/plot-bamstats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/wgsim_eval.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/soap2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/sam2vcf.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/bowtie2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/novo2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8/bin/psl2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl"
/nix/store/rnpdc15cny8svb9daadbsi6z4v798xmy-samtools-1.8
```
