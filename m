From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20180701_a -> 20180801_a
Date: Mon, 13 Aug 2018 16:42:43 +0000
Message-ID: <44984.c412583866@nixpkgs.nixlore.dev>
In-Reply-To: <44984@nixpkgs.nixlore.dev>
References: <44984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44984#issuecomment-412583866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44984&attempt_id=e0986d73-d8c7-4540-aa70-c2f1613b40c9)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/libexec/lib/liblapack.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/libexec  /nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/bin
patching script interpreter paths in /nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a
/nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl -w"
/nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl -w"
/nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl -w"
/nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a...
/nix/store/14n7j9m9i79zn7inxx7b9p0v1fi1pl5f-gildas-20180801_a
```
