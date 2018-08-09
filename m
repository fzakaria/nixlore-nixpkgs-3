From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Authen-ModAuthPubTkt: init at 0.1.1
Date: Thu, 09 Aug 2018 06:54:43 +0000
Message-ID: <44785.c411656447@nixpkgs.nixlore.dev>
In-Reply-To: <44785@nixpkgs.nixlore.dev>
References: <44785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44785#issuecomment-411656447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44785&attempt_id=596adc7b-b946-49ac-a8ca-8d8745f1ee7e)

Attempted: perlPackages.AuthenModAuthPubTkt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1/lib  /nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1/bin
patching script interpreter paths in /nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1
/nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1/bin/mod_auth_pubtkt.pl: interpreter directive changed from "/usr/bin/env perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/lib/perl5/site_perl -I/nix/store/vwvbhfrv1sszkr59mhgggli5c0hd5v6d-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl"
checking for references to /build in /nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/0c7a9qcfybvjip5j17k6w95qimkyva6a-perl-Authen-ModAuthPubTkt-0.1.1-devdoc
gzipping man pages under /nix/store/0c7a9qcfybvjip5j17k6w95qimkyva6a-perl-Authen-ModAuthPubTkt-0.1.1-devdoc/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0c7a9qcfybvjip5j17k6w95qimkyva6a-perl-Authen-ModAuthPubTkt-0.1.1-devdoc
checking for references to /build in /nix/store/0c7a9qcfybvjip5j17k6w95qimkyva6a-perl-Authen-ModAuthPubTkt-0.1.1-devdoc...
/nix/store/jnh90l4rfgl62264xwffpvvs0ydd8rsv-perl-Authen-ModAuthPubTkt-0.1.1
```
