From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Thu, 18 Oct 2018 16:43:07 +0000
Message-ID: <48671.c431080168@nixpkgs.nixlore.dev>
In-Reply-To: <48671@nixpkgs.nixlore.dev>
References: <48671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48671#issuecomment-431080168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48671&attempt_id=82ca2661-cc35-4e7c-9ed0-8f99f8d42fe2)

Attempted: imlib2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zc4w1wrcccrkqa2fczdgwvp05dwv70jg-imlib2-1.5.1-bin/bin
patching script interpreter paths in /nix/store/zc4w1wrcccrkqa2fczdgwvp05dwv70jg-imlib2-1.5.1-bin
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5mrk1d9khkshv9r6jigapvq9qawf472-imlib2-1.5.1/lib
patching script interpreter paths in /nix/store/p5mrk1d9khkshv9r6jigapvq9qawf472-imlib2-1.5.1
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5wlyvcrs39rzyav3vypf6vxrmjmm977-imlib2-1.5.1-dev/lib  /nix/store/g5wlyvcrs39rzyav3vypf6vxrmjmm977-imlib2-1.5.1-dev/bin
patching script interpreter paths in /nix/store/g5wlyvcrs39rzyav3vypf6vxrmjmm977-imlib2-1.5.1-dev
/nix/store/g5wlyvcrs39rzyav3vypf6vxrmjmm977-imlib2-1.5.1-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/zc4w1wrcccrkqa2fczdgwvp05dwv70jg-imlib2-1.5.1-bin
```
