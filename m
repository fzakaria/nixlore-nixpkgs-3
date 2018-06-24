From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.7 -> 1.6.8
Date: Sun, 24 Jun 2018 03:09:10 +0000
Message-ID: <42472.c399725340@nixpkgs.nixlore.dev>
In-Reply-To: <42472@nixpkgs.nixlore.dev>
References: <42472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42472#issuecomment-399725340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42472&attempt_id=cfd0ba2a-f12c-4935-9b41-9b1a90e81781)

Attempted: openfst

Partial log (click to expand)
```
shrinking /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/bin/fstcompile
shrinking /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/bin/fstclosure
shrinking /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/bin/fstarcsort
shrinking /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/lib/libfstscript.so.10.0.0
shrinking /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/lib/libfst.so.11.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/lib  /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8/bin
patching script interpreter paths in /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8
checking for references to /build in /nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8...
/nix/store/3n4xifwzkca91hv9b2r873awq9r8wqg2-openfst-1.6.8
```
