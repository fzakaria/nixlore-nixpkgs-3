From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 14:42:38 +0000
Message-ID: <30429.c373045747@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373045747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=01a5c398-d30e-4071-a154-323d5bc9e224)

Attempted: alot, gpgme

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1kldswfcqxsv5dz2x0lfrhnhnfr76mbw-python2.7-alot-0.7
checking for references to /build in /nix/store/1kldswfcqxsv5dz2x0lfrhnhnfr76mbw-python2.7-alot-0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/9zrzpmwr5p3b306djdlhxzj3m3ch3qzj-python2.7-alot-0.7-man
gzipping man pages under /nix/store/9zrzpmwr5p3b306djdlhxzj3m3ch3qzj-python2.7-alot-0.7-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9zrzpmwr5p3b306djdlhxzj3m3ch3qzj-python2.7-alot-0.7-man
checking for references to /build in /nix/store/9zrzpmwr5p3b306djdlhxzj3m3ch3qzj-python2.7-alot-0.7-man...
wrapping `/nix/store/1kldswfcqxsv5dz2x0lfrhnhnfr76mbw-python2.7-alot-0.7/bin/.alot-wrapped'...
/nix/store/1kldswfcqxsv5dz2x0lfrhnhnfr76mbw-python2.7-alot-0.7
/nix/store/vwn1idrl8cvfcvkh2wcnxb8z2id6k3hb-gpgme-1.10.0
```
