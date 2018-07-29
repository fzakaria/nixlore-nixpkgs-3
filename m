From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stog: 0.17.0 -> 0.18.0
Date: Sun, 29 Jul 2018 14:27:11 +0000
Message-ID: <44193.c408681436@nixpkgs.nixlore.dev>
In-Reply-To: <44193@nixpkgs.nixlore.dev>
References: <44193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44193#issuecomment-408681436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44193&attempt_id=83a79046-0f9c-485b-a0d5-7159ba9b6bb1)

Attempted: stog

Partial log (click to expand)
```
          stog-ocaml-session \
  mk-stog mk-stog.byte mk-stog-ocaml-session \
  latex2stog latex2stog.byte \
  /nix/store/5v9xhliglgxy7fvh999y35wab4pcj12k-stog-0.18.0/bin
make[1]: Leaving directory '/private/tmp/nix-build-stog-0.18.0.drv-0/source/src'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5v9xhliglgxy7fvh999y35wab4pcj12k-stog-0.18.0/lib  /nix/store/5v9xhliglgxy7fvh999y35wab4pcj12k-stog-0.18.0/bin
patching script interpreter paths in /nix/store/5v9xhliglgxy7fvh999y35wab4pcj12k-stog-0.18.0
/nix/store/5v9xhliglgxy7fvh999y35wab4pcj12k-stog-0.18.0
```
