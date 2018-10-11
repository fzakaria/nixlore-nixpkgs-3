From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_a -> 20181001_b
Date: Thu, 11 Oct 2018 09:19:13 +0000
Message-ID: <48200.c428883557@nixpkgs.nixlore.dev>
In-Reply-To: <48200@nixpkgs.nixlore.dev>
References: <48200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48200#issuecomment-428883557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48200&attempt_id=163a6378-c5de-4c37-8c8d-0e324d4bc501)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec/bin/classic-demo-read
shrinking /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec/bin/sic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec  /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/bin
patching script interpreter paths in /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b
/nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
/nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
/nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
/nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/fcjqzqwq9m7cqlrszxwlpnfhrw1zcw41-gildas-20181001_b...
```
