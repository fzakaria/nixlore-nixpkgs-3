From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Thu, 05 Jul 2018 18:32:56 +0000
Message-ID: <43074.c402813874@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#issuecomment-402813874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43074&attempt_id=6b2005a8-6d96-429d-8f92-ba8dc107802e)

Attempted: emv, grepm, nix-generate-from-cpan, nixpkgs-lint

The following builds were skipped because they don't evaluate on aarch64-linux: apktool

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9431s8yli55irp69lx09i9r8mxwvik9w-mutt-1.10.0
/nix/store/9431s8yli55irp69lx09i9r8mxwvik9w-mutt-1.10.0/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl -w"
/nix/store/9431s8yli55irp69lx09i9r8mxwvik9w-mutt-1.10.0/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9431s8yli55irp69lx09i9r8mxwvik9w-mutt-1.10.0/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9431s8yli55irp69lx09i9r8mxwvik9w-mutt-1.10.0...
building '/nix/store/49gn3kr2fmcw1zgwcl764l50r7gng6l0-grepm-0.6.drv'...
/nix/store/ljh9l72rh4b2s12hqj40f0s0srmddpim-emv-1.95
/nix/store/vindq3m4917yw33chbfmcq90dq16pyvc-grepm-0.6
/nix/store/bnsqvdgx5ic4s5k2b5dfkdd0wy93hcd9-nix-generate-from-cpan-3
/nix/store/1pbqhvgmscsy6rjfjwahcpikqf7dv1p7-nixpkgs-lint-1
```
