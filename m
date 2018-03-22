From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 18:53:05 +0000
Message-ID: <37589.c375419246@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375419246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=bf4827b9-112a-48d6-9a4b-bb3572c0a604)

Attempted: guile_2_2, guile_2_0

The following builds were skipped because they don't evaluate on x86_64-linux: lilypond, guile_1_8

Partial log (click to expand)
```
cannot find section .dynstr
shrinking RPATHs of ELF executables and libraries in /nix/store/vwqicfbm3gkya0i3kzamwsj2rsjiacjf-guile-2.2.3-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwqicfbm3gkya0i3kzamwsj2rsjiacjf-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/vwqicfbm3gkya0i3kzamwsj2rsjiacjf-guile-2.2.3-dev
checking for references to /build in /nix/store/vwqicfbm3gkya0i3kzamwsj2rsjiacjf-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6y3bwg391hy2p97ns2538jqbz2a66qvy-guile-2.2.3-info
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6y3bwg391hy2p97ns2538jqbz2a66qvy-guile-2.2.3-info
checking for references to /build in /nix/store/6y3bwg391hy2p97ns2538jqbz2a66qvy-guile-2.2.3-info...
```
