From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Tue, 27 Nov 2018 22:09:15 +0000
Message-ID: <50927.c442236477@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-442236477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50927&attempt_id=ab32fb18-9b6d-455e-8858-8e3fa6ecbffc)

Attempted: neomutt

Partial log (click to expand)
```
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/libexec  /nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/bin
patching script interpreter paths in /nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/maxij11md81wwwc9nh9c7nz40b7m0n1w-perl-5.28.0/bin/perl -w"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/i1v4j8g9995bmy3sdr6cl7fiirb2nr1a-neomutt-20180716
```
