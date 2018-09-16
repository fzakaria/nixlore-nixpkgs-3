From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: Init at 0.2.8
Date: Sun, 16 Sep 2018 12:44:03 +0000
Message-ID: <46691.c421759314@nixpkgs.nixlore.dev>
In-Reply-To: <46691@nixpkgs.nixlore.dev>
References: <46691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46691#issuecomment-421759314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46691&attempt_id=8832df70-5d8f-4127-becf-e85daa7130d5)

Attempted: richgo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin
shrinking /nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin/bin/richgo
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin/bin
patching script interpreter paths in /nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin
checking for references to /build in /nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vz4al77sh2gmv032kg5axlvgp7j3g8d0-richgo-0.2.8-bin
```
