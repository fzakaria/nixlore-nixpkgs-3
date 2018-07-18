From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: factor wrapper out into its own file
Date: Wed, 18 Jul 2018 12:25:15 +0000
Message-ID: <43691.c405912718@nixpkgs.nixlore.dev>
In-Reply-To: <43691@nixpkgs.nixlore.dev>
References: <43691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43691#issuecomment-405912718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43691&attempt_id=025b2b7a-5c76-4e17-9842-edca2c1385a7)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/c9wx84v10yfylkxywpynck304c2qq7k6-termite-13/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9wx84v10yfylkxywpynck304c2qq7k6-termite-13/bin
patching script interpreter paths in /nix/store/c9wx84v10yfylkxywpynck304c2qq7k6-termite-13
checking for references to /build in /nix/store/c9wx84v10yfylkxywpynck304c2qq7k6-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/ra030q7a8kbb04kgla8ibanvicrqnjld-termite-13-terminfo
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ra030q7a8kbb04kgla8ibanvicrqnjld-termite-13-terminfo
checking for references to /build in /nix/store/ra030q7a8kbb04kgla8ibanvicrqnjld-termite-13-terminfo...
/nix/store/c9wx84v10yfylkxywpynck304c2qq7k6-termite-13
```
