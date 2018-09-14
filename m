From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 1.14 -> 1.17
Date: Fri, 14 Sep 2018 12:53:54 +0000
Message-ID: <46645.c421349211@nixpkgs.nixlore.dev>
In-Reply-To: <46645@nixpkgs.nixlore.dev>
References: <46645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46645#issuecomment-421349211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46645&attempt_id=927aa8f6-a1fc-405d-93c8-524912d40ab4)

Attempted: scaleway-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin
shrinking /nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin/bin/scw
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin/bin
patching script interpreter paths in /nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin
checking for references to /build in /nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/yp52d25a8fxb3g6nxn4kca7hiqwbas3f-scaleway-cli-1.17-bin
```
