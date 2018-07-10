From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xtmpl: 0.16.0 -> 0.17.0
Date: Tue, 10 Jul 2018 23:11:38 +0000
Message-ID: <43304.c403994397@nixpkgs.nixlore.dev>
In-Reply-To: <43304@nixpkgs.nixlore.dev>
References: <43304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43304#issuecomment-403994397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43304&attempt_id=467c5a90-caeb-49ea-807b-9f16d20125cf)

Attempted: stog

Partial log (click to expand)
```
          stog-ocaml-session \
  mk-stog mk-stog.byte mk-stog-ocaml-session \
  latex2stog latex2stog.byte \
  /nix/store/n1smsa9ihabsbf3hai44vll0ws9h7zz5-stog-0.17.0/bin
make[1]: Leaving directory '/private/tmp/nix-build-stog-0.17.0.drv-0/source/src'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1smsa9ihabsbf3hai44vll0ws9h7zz5-stog-0.17.0/lib  /nix/store/n1smsa9ihabsbf3hai44vll0ws9h7zz5-stog-0.17.0/bin
patching script interpreter paths in /nix/store/n1smsa9ihabsbf3hai44vll0ws9h7zz5-stog-0.17.0
/nix/store/n1smsa9ihabsbf3hai44vll0ws9h7zz5-stog-0.17.0
```
