From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqprime: init at 8.7.2 & 8.8
Date: Mon, 01 Oct 2018 10:53:35 +0000
Message-ID: <47589.c425866324@nixpkgs.nixlore.dev>
In-Reply-To: <47589@nixpkgs.nixlore.dev>
References: <47589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47589#issuecomment-425866324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47589&attempt_id=ebd10df0-4b95-4045-ae5f-0f5b437df982)

Attempted: coqPackages.coqprime, coqPackages_8_7.coqprime

Partial log (click to expand)
```
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rp8ghkahckywj9iqyak4vb8mrhbmiz1n-coq8.8-coqprime-8.8
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp8ghkahckywj9iqyak4vb8mrhbmiz1n-coq8.8-coqprime-8.8/lib
patching script interpreter paths in /nix/store/rp8ghkahckywj9iqyak4vb8mrhbmiz1n-coq8.8-coqprime-8.8
checking for references to /build in /nix/store/rp8ghkahckywj9iqyak4vb8mrhbmiz1n-coq8.8-coqprime-8.8...
/nix/store/rp8ghkahckywj9iqyak4vb8mrhbmiz1n-coq8.8-coqprime-8.8
/nix/store/z5laj7mifjkvdwb7f1kbb01br4n6l2b5-coq8.7-coqprime-8.7.2
```
