From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Wed, 07 Nov 2018 09:21:40 +0000
Message-ID: <49834.c436558429@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436558429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=cfec9e86-0264-4d75-9a0c-1d0e6e0c9cbd)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/classic-read
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec  /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/bin
patching script interpreter paths in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl -w"
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a...
/nix/store/nl6sivm75vg194dvh0ybcshamfy7hxl7-gildas-20181101_a
```
