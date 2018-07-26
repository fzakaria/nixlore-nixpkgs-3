From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Thu, 26 Jul 2018 15:02:54 +0000
Message-ID: <44129.c408127943@nixpkgs.nixlore.dev>
In-Reply-To: <44129@nixpkgs.nixlore.dev>
References: <44129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44129#issuecomment-408127943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44129&attempt_id=5981e5f5-e1fd-496d-a047-178f060cc40f)

Attempted: giac

Partial log (click to expand)
```
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59/lib  /nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59
/nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/814lpj8pm3y5zfm6z68qr7bmdfxssbpz-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/pibf3va5hjsqmz98di3jk934msqlym5q-giac-1.4.9-59-doc
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pibf3va5hjsqmz98di3jk934msqlym5q-giac-1.4.9-59-doc
checking for references to /build in /nix/store/pibf3va5hjsqmz98di3jk934msqlym5q-giac-1.4.9-59-doc...
/nix/store/7ld77v2nhjyf21513drysaimfk7lg0jr-giac-1.4.9-59
```
