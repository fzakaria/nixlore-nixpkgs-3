From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Authen-ModAuthPubTkt: init at 0.1.1
Date: Thu, 09 Aug 2018 06:58:41 +0000
Message-ID: <44785.c411657290@nixpkgs.nixlore.dev>
In-Reply-To: <44785@nixpkgs.nixlore.dev>
References: <44785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44785#issuecomment-411657290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44785&attempt_id=7a5d204b-8943-4343-b3bb-799cd94f7a77)

Attempted: perlPackages.AuthenModAuthPubTkt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1/lib  /nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1/bin
patching script interpreter paths in /nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1
/nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1/bin/mod_auth_pubtkt.pl: interpreter directive changed from "/usr/bin/env perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/lib/perl5/site_perl -I/nix/store/13l8hiyan9skzzvzv0b7wzv51hrpkgf2-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl"
checking for references to /build in /nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/d9s5r1b9i6ijxwanq6vjv315vcgqh3sj-perl-Authen-ModAuthPubTkt-0.1.1-devdoc
gzipping man pages under /nix/store/d9s5r1b9i6ijxwanq6vjv315vcgqh3sj-perl-Authen-ModAuthPubTkt-0.1.1-devdoc/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d9s5r1b9i6ijxwanq6vjv315vcgqh3sj-perl-Authen-ModAuthPubTkt-0.1.1-devdoc
checking for references to /build in /nix/store/d9s5r1b9i6ijxwanq6vjv315vcgqh3sj-perl-Authen-ModAuthPubTkt-0.1.1-devdoc...
/nix/store/nkkgrd8g5mji3835ggzljq59b4fhrk6z-perl-Authen-ModAuthPubTkt-0.1.1
```
