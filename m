From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Tue, 06 Nov 2018 16:34:08 +0000
Message-ID: <49834.c436318489@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436318489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=0826440d-3637-46ea-878b-a76f37ed2080)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/telcal
shrinking /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/hlp2tex
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec  /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/bin
patching script interpreter paths in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a...
```
