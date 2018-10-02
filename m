From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20180901_a -> 20181001_a
Date: Tue, 02 Oct 2018 10:16:31 +0000
Message-ID: <47657.c426222192@nixpkgs.nixlore.dev>
In-Reply-To: <47657@nixpkgs.nixlore.dev>
References: <47657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47657#issuecomment-426222192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47657&attempt_id=910a16df-63f1-455c-ab06-5e32d908afb3)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec/bin/flux
shrinking /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec/bin/f2f90
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec  /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/bin
patching script interpreter paths in /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a
/nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
/nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
/nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
/nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/i8g0zwmd90ranswck6cgrlqlhgf5iq66-gildas-20181001_a...
```
