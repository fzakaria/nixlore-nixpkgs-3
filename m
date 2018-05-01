From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlformat: init at 1.04
Date: Tue, 01 May 2018 01:03:04 +0000
Message-ID: <39785.c385573500@nixpkgs.nixlore.dev>
In-Reply-To: <39785@nixpkgs.nixlore.dev>
References: <39785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39785#issuecomment-385573500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39785&attempt_id=c7a3e3c9-17ae-4fc1-91d3-979190f8bcad)

Attempted: xmlformat

Partial log (click to expand)
```
patching script interpreter paths in ./xmlformat.pl
./xmlformat.pl: interpreter directive changed from " /usr/bin/perl -w " to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl -w"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w6prxp0r1dawmrs9lp9yyfp2k0yy90b2-xmlformat-1.04
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6prxp0r1dawmrs9lp9yyfp2k0yy90b2-xmlformat-1.04/bin
patching script interpreter paths in /nix/store/w6prxp0r1dawmrs9lp9yyfp2k0yy90b2-xmlformat-1.04
checking for references to /build in /nix/store/w6prxp0r1dawmrs9lp9yyfp2k0yy90b2-xmlformat-1.04...
/nix/store/w6prxp0r1dawmrs9lp9yyfp2k0yy90b2-xmlformat-1.04
```
