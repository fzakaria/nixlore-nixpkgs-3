From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 27.0.0 -> 28.2.0
Date: Sat, 27 Oct 2018 13:05:34 +0000
Message-ID: <49253.c433618636@nixpkgs.nixlore.dev>
In-Reply-To: <49253@nixpkgs.nixlore.dev>
References: <49253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49253#issuecomment-433618636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49253&attempt_id=fca332c4-786b-4281-b721-0f8131c13ef7)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0/bin/mkvextract
shrinking /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0/bin/mkvinfo
shrinking /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0/bin/mkvmerge
gzipping man pages under /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0/bin
/nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0
patching script interpreter paths in /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0
checking for references to /build in /nix/store/mn0v8mkwb1kwqgmp0fxrllr4vwlmzvqa-mkvtoolnix-28.2.0...
postPatchMkspecs
```
