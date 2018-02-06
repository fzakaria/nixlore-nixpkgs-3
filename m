From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samtools & htslib: 1.6 -> 1.7
Date: Tue, 06 Feb 2018 14:53:20 +0000
Message-ID: <34668.c363446119@nixpkgs.nixlore.dev>
In-Reply-To: <34668@nixpkgs.nixlore.dev>
References: <34668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34668#issuecomment-363446119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34668&attempt_id=d832a6f8-fc91-4b1a-b49b-4b97e437a41b)

Partial log (click to expand)
```
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/export2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/wgsim_eval.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/zoom2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/novo2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/interpolate_sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/blast2sam.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7/bin/samtools.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-samtools-1.7.drv-0 in /nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7...
/nix/store/x4vwfwb4vbjfr7jzcy4ldgj3j5ripjr7-htslib-1.7
/nix/store/4w6zs2956vjj1zin1cmc6792dw4akplg-samtools-1.7
```
