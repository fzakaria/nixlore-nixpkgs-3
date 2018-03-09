From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.3 -> 1.6.6
Date: Fri, 09 Mar 2018 13:24:02 +0000
Message-ID: <36637.c371810821@nixpkgs.nixlore.dev>
In-Reply-To: <36637@nixpkgs.nixlore.dev>
References: <36637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36637#issuecomment-371810821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36637&attempt_id=f80af2ef-aacf-449f-b200-eadb8db0d96c)

Partial log (click to expand)
```
shrinking /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/bin/fstcompile
shrinking /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/bin/fstclosure
shrinking /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/bin/fstarcsort
shrinking /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/lib/libfstscript.so.9.0.0
shrinking /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/lib/libfst.so.9.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/lib  /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6/bin
patching script interpreter paths in /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6
checking for references to /build in /nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6...
/nix/store/5aqp6hvr3980jarx3nffdfg9sqn3sjp7-openfst-1.6.6
```
