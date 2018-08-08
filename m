From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcftools: 0.1.15 -> 0.1.16
Date: Wed, 08 Aug 2018 08:00:44 +0000
Message-ID: <44681.c411321705@nixpkgs.nixlore.dev>
In-Reply-To: <44681@nixpkgs.nixlore.dev>
References: <44681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44681#issuecomment-411321705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44681&attempt_id=45f06b5f-4b53-4193-bd3f-52b92170baa8)

Attempted: vcftools

Partial log (click to expand)
```
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/vcf-sort: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/vcf-compare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/fill-fs: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/fill-an-ac: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/vcf-annotate: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/vcf-concat: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/vcf-phased-join: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16/bin/fill-ref-md5: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16...
/nix/store/mdvfh6jjal6nqdnvlhivajij0g4kfjcw-vcftools-0.1.16
```
