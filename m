From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 44 -> 45
Date: Sun, 01 Apr 2018 01:59:11 +0000
Message-ID: <38279.c377737083@nixpkgs.nixlore.dev>
In-Reply-To: <38279@nixpkgs.nixlore.dev>
References: <38279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38279#issuecomment-377737083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38279&attempt_id=bab6241f-cfd7-49e3-a873-feab8d020896)

Attempted: binaryen

Partial log (click to expand)
```
-- Installing: /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin/wasm-emscripten-finalize
-- Installing: /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin/wasm-as
-- Installing: /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin/wasm-dis
-- Installing: /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin/wasm-ctor-eval
-- Installing: /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin/wasm-reduce
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/lib  /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45/bin
patching script interpreter paths in /nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45
/nix/store/s4aaxrk5nvdxwczs1dxav4jiakyb143w-binaryen-45
```
