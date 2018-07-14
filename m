From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 19:08:03 +0000
Message-ID: <43430.c405043580@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-405043580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43430&attempt_id=8bdf6bbc-df5f-4b52-90ab-7d24e6fe58e5)

Attempted: rebar3, hex2nix

Partial log (click to expand)
```
===> Compiling hex2nix
===> Building escript...
mkdir -p ""/nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7/bin""
cp "/private/tmp/nix-build-hex2nix-0.0.6-a31eadd7.drv-0/source/_build/default/bin/hex2nix" ""/nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7/bin""
chmod a+x ""/nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7/bin"/hex2nix"
post-installation fixup
patching script interpreter paths in /nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7
/nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7/bin/hex2nix: interpreter directive changed from "/usr/bin/env escript" to "/nix/store/3w57r99256aik5iv5isf6ssil7wdbvr6-erlang-19.3.6.6/bin/escript"
/nix/store/svgxisy3fjai0nrx4pqqpjan6bs5jsc4-rebar3-3.6.1
/nix/store/sm34rmva5048fkp2qnkj9yif65s404qw-hex2nix-0.0.6-a31eadd7
```
