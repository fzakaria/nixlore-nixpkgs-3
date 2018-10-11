From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsctools: 1.4.25 -> 1.5.3
Date: Thu, 11 Oct 2018 21:38:26 +0000
Message-ID: <48235.c429127839@nixpkgs.nixlore.dev>
In-Reply-To: <48235@nixpkgs.nixlore.dev>
References: <48235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48235#issuecomment-429127839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48235&attempt_id=f90da256-d82a-466f-8cf1-5f9cc7cabe55)

Attempted: pcsctools

Partial log (click to expand)
```
shrinking /nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/bin/.pcsc_scan-wrapped
gzipping man pages under /nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/bin
patching script interpreter paths in /nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3
/nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/bin/.ATR_analysis-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/bin/.gscriptor-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3/bin/.scriptor-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3...
/nix/store/8fw0s9w4h1whh3nnjgnj4i2hrqhbai4r-pcsc-tools-1.5.3
```
