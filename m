From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Fri, 10 Aug 2018 09:14:07 +0000
Message-ID: <42885.c412026157@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-412026157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=47128cc1-0d72-4862-a45a-07f0309463f0)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec/python/pyclassfiller/_core.so
shrinking /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec/python/pysic.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec  /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/bin
patching script interpreter paths in /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a
/nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh -e"
/nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
/nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
/nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
checking for references to /build in /nix/store/2rrv9ihaw2j8z8m37885py4bgrdp3qbg-gildas-20180701_a...
```
