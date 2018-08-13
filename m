From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20180701_a -> 20180801_a
Date: Mon, 13 Aug 2018 16:36:08 +0000
Message-ID: <44984.c412581820@nixpkgs.nixlore.dev>
In-Reply-To: <44984@nixpkgs.nixlore.dev>
References: <44984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44984#issuecomment-412581820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44984&attempt_id=89786092-8437-46b3-827a-f4b98113064b)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec/lib/libginc.so
shrinking /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec/lib/libclassfit.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec  /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/bin
patching script interpreter paths in /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a
/nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
/nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
/nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
/nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/3w0kjpr828nvdpw7mfq9h8ls21jci7g5-gildas-20180801_a...
```
