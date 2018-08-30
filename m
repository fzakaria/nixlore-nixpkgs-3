From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 25.0.0 -> 26.0.0
Date: Thu, 30 Aug 2018 21:22:07 +0000
Message-ID: <45812.c417471442@nixpkgs.nixlore.dev>
In-Reply-To: <45812@nixpkgs.nixlore.dev>
References: <45812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45812#issuecomment-417471442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45812&attempt_id=0a1ae4e5-8dd1-4f06-890e-287d5a94d783)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0/bin/mkvinfo
shrinking /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0/bin/mkvtoolnix-gui
shrinking /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0/bin/mkvextract
gzipping man pages under /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0
stripping (with command strip and flags -S) in /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0/bin
patching script interpreter paths in /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0
checking for references to /build in /nix/store/28n3vypy12x3v257afxap7wbwzxb8585-mkvtoolnix-26.0.0...
postPatchMkspecs
```
