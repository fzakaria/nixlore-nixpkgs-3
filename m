From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 15:18:54 +0000
Message-ID: <41690.c395794152@nixpkgs.nixlore.dev>
In-Reply-To: <41690@nixpkgs.nixlore.dev>
References: <41690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41690#issuecomment-395794152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41690&attempt_id=f18f2d77-cf9a-4f21-9b8e-f7b21ac3e771)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
Patching '/nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev
Patching '/nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev
Patching '/nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/68rfhhi0rba8380m0svmbjb59lcnax64-harfbuzz-icu-1.8.0/lib
patching script interpreter paths in /nix/store/68rfhhi0rba8380m0svmbjb59lcnax64-harfbuzz-icu-1.8.0
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev/lib  /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev/bin
patching script interpreter paths in /nix/store/xsd3fnzdz4di1r0hhlbngdbdj7ams7j6-harfbuzz-icu-1.8.0-dev
/nix/store/68rfhhi0rba8380m0svmbjb59lcnax64-harfbuzz-icu-1.8.0
```
