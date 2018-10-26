From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: 2.0.91 -> 2.0.97
Date: Fri, 26 Oct 2018 07:09:36 +0000
Message-ID: <49133.c433309582@nixpkgs.nixlore.dev>
In-Reply-To: <49133@nixpkgs.nixlore.dev>
References: <49133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49133#issuecomment-433309582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49133&attempt_id=595856db-e67b-4bcb-b268-e98e86f91d49)

Attempted: trufflehog

Partial log (click to expand)
```
Successfully installed truffleHog-2.0.97
/build/truffleHog-2.0.97
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97/lib  /nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97/bin
patching script interpreter paths in /nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97
checking for references to /build in /nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97...
wrapping `/nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97/bin/trufflehog'...
/nix/store/jhvrskyy9gwgzw02cqa8mrb23h246mvf-truffleHog-2.0.97
```
