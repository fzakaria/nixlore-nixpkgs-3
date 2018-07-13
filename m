From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Fri, 13 Jul 2018 22:58:14 +0000
Message-ID: <43415.c404973791@nixpkgs.nixlore.dev>
In-Reply-To: <43415@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#issuecomment-404973791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43415&attempt_id=c6021b22-0db8-4b64-9530-441bf291e6b4)

Attempted: termite

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/29k45b79lh00bzdaw7zzhbi6mljpn2gv-termite-13/bin/termite
gzipping man pages under /nix/store/29k45b79lh00bzdaw7zzhbi6mljpn2gv-termite-13/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/29k45b79lh00bzdaw7zzhbi6mljpn2gv-termite-13/bin
patching script interpreter paths in /nix/store/29k45b79lh00bzdaw7zzhbi6mljpn2gv-termite-13
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8r8gxin2smmcg581vki5wir81xdxcvks-termite-13-terminfo
/nix/store/29k45b79lh00bzdaw7zzhbi6mljpn2gv-termite-13
```
