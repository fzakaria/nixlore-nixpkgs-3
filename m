From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: 2.9.4 -> 2.9.7
Date: Tue, 15 May 2018 18:47:30 +0000
Message-ID: <40562.c389273207@nixpkgs.nixlore.dev>
In-Reply-To: <40562@nixpkgs.nixlore.dev>
References: <40562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40562#issuecomment-389273207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40562&attempt_id=f2c0746f-bc51-42ef-a657-d64f740d31e3)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/gm3y2sgw5b9q22pv50lkvbxr5wv8jsi9-nano-2.9.7/bin/nano
gzipping man pages under /nix/store/gm3y2sgw5b9q22pv50lkvbxr5wv8jsi9-nano-2.9.7/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gm3y2sgw5b9q22pv50lkvbxr5wv8jsi9-nano-2.9.7/bin
patching script interpreter paths in /nix/store/gm3y2sgw5b9q22pv50lkvbxr5wv8jsi9-nano-2.9.7
checking for references to /build in /nix/store/gm3y2sgw5b9q22pv50lkvbxr5wv8jsi9-nano-2.9.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/fgxrlvlahykkai08gfq49afl20xqwgkf-nano-2.9.7-info
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fgxrlvlahykkai08gfq49afl20xqwgkf-nano-2.9.7-info
checking for references to /build in /nix/store/fgxrlvlahykkai08gfq49afl20xqwgkf-nano-2.9.7-info...
```
