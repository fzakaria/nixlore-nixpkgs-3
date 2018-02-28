From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts: 0.7.6 -> 1.0
Date: Wed, 28 Feb 2018 04:54:00 +0000
Message-ID: <36068.c369121352@nixpkgs.nixlore.dev>
In-Reply-To: <36068@nixpkgs.nixlore.dev>
References: <36068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36068#issuecomment-369121352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36068&attempt_id=875be3bb-dad1-45ff-ac71-c6d2e2e16045)

Partial log (click to expand)
```
install -c -d /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/bin
install -c ts /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/bin
install -c -d /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/share/man/man1
install -c -m 644 ts.1 /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0/bin
patching script interpreter paths in /nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0
/nix/store/fqs5n4y7yzhf2ncy3aj5n5xlzqqc6dhq-ts-1.0
```
