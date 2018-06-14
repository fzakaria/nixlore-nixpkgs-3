From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.8 -> 6.5.0
Date: Thu, 14 Jun 2018 23:12:25 +0000
Message-ID: <42038.c397465716@nixpkgs.nixlore.dev>
In-Reply-To: <42038@nixpkgs.nixlore.dev>
References: <42038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42038#issuecomment-397465716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42038&attempt_id=0f54cbc5-c6bd-4616-869d-7a6738faf510)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/lib/libACE.so.6.5.0
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/lib  /nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/bin
patching script interpreter paths in /nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0
/nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w3gh2kzbx665bx3x8cvpa81vvqhqwy7w-perl-5.24.3/bin/perl"
/nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bkjfiwh7v0gbxfrynvm9xzj2h0xid604-bash-4.4-p19/bin/sh"
/nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w3gh2kzbx665bx3x8cvpa81vvqhqwy7w-perl-5.24.3/bin/perl"
/nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w3gh2kzbx665bx3x8cvpa81vvqhqwy7w-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0...
/nix/store/a4svy503y6g6dfqcc45sn0hygj6fywpv-ace-6.5.0
```
