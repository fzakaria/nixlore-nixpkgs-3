From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.8 -> 1.12.10
Date: Thu, 09 Aug 2018 01:38:30 +0000
Message-ID: <44789.c411609337@nixpkgs.nixlore.dev>
In-Reply-To: <44789@nixpkgs.nixlore.dev>
References: <44789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44789#issuecomment-411609337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44789&attempt_id=bbc04cac-6cce-43a4-9697-d65a353aeafa)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/iamn85z2x7ng6n5lxm8k9rsiy7qj8nj6-dbus-1.12.10-dev/lib
patching script interpreter paths in /nix/store/iamn85z2x7ng6n5lxm8k9rsiy7qj8nj6-dbus-1.12.10-dev
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajgj91srysadn268zc7rprrcdv78q547-dbus-1.12.10-lib/lib
patching script interpreter paths in /nix/store/ajgj91srysadn268zc7rprrcdv78q547-dbus-1.12.10-lib
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kwxlw6fqw4k8msnnzfn9sagp65ylzj2g-dbus-1.12.10-doc
Moving /nix/store/sa6in8im3wd82r9923008s22j0bg762p-dbus-1.12.10/bin/dbus-launch to /nix/store/ajgj91srysadn268zc7rprrcdv78q547-dbus-1.12.10-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/sa6in8im3wd82r9923008s22j0bg762p-dbus-1.12.10/bin': Directory not empty
/nix/store/sa6in8im3wd82r9923008s22j0bg762p-dbus-1.12.10
```
