From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsctools: 1.4.25 -> 1.5.3
Date: Thu, 11 Oct 2018 21:38:24 +0000
Message-ID: <48235.c429127829@nixpkgs.nixlore.dev>
In-Reply-To: <48235@nixpkgs.nixlore.dev>
References: <48235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48235#issuecomment-429127829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48235&attempt_id=bb9fdb7d-c87c-4d7b-b507-f832144b22fe)

Attempted: pcsctools

Partial log (click to expand)
```
shrinking /nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/bin/.pcsc_scan-wrapped
gzipping man pages under /nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/bin
patching script interpreter paths in /nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3
/nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/bin/.ATR_analysis-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
/nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/bin/.gscriptor-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
/nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3/bin/.scriptor-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3...
/nix/store/k56imd9kc5kakgqc04wkqc8kgjkc6518-pcsc-tools-1.5.3
```
