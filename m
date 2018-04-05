From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml-camlp4: add deriving support
Date: Thu, 05 Apr 2018 13:19:54 +0000
Message-ID: <38447.c378933053@nixpkgs.nixlore.dev>
In-Reply-To: <38447@nixpkgs.nixlore.dev>
References: <38447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38447#issuecomment-378933053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38447&attempt_id=c1468407-8ecd-47b0-b8d8-4755f17099f0)

Attempted: stog

Partial log (click to expand)
```
          stog-ocaml-session \
  mk-stog mk-stog.byte mk-stog-ocaml-session \
  latex2stog latex2stog.byte \
  /nix/store/y7cyh93ahw55xrkb6n9fxqwhzxdxj611-stog-0.17.0/bin
make[1]: Leaving directory '/private/tmp/nix-build-stog-0.17.0.drv-0/source/src'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7cyh93ahw55xrkb6n9fxqwhzxdxj611-stog-0.17.0/lib  /nix/store/y7cyh93ahw55xrkb6n9fxqwhzxdxj611-stog-0.17.0/bin
patching script interpreter paths in /nix/store/y7cyh93ahw55xrkb6n9fxqwhzxdxj611-stog-0.17.0
/nix/store/y7cyh93ahw55xrkb6n9fxqwhzxdxj611-stog-0.17.0
```
