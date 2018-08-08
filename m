From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcftools: 0.1.15 -> 0.1.16
Date: Wed, 08 Aug 2018 08:04:15 +0000
Message-ID: <44681.c411322621@nixpkgs.nixlore.dev>
In-Reply-To: <44681@nixpkgs.nixlore.dev>
References: <44681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44681#issuecomment-411322621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44681&attempt_id=2cfd30ef-5905-4902-a25d-9de55bc49285)

Attempted: vcftools

Partial log (click to expand)
```
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/vcf-consensus: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/vcf-concat: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/vcf-compare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/vcf-annotate: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/fill-ref-md5: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/fill-fs: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/fill-an-ac: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16/bin/fill-aa: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16...
/nix/store/0h50is9aph0fw564hmqcrvw79lnkpmm1-vcftools-0.1.16
```
