From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] backport trezord: 2.0.19 -> 2.0.24
Date: Wed, 07 Nov 2018 08:16:01 +0000
Message-ID: <49832.c436540435@nixpkgs.nixlore.dev>
In-Reply-To: <49832@nixpkgs.nixlore.dev>
References: <49832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49832#issuecomment-436540435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49832&attempt_id=6f7cbd8e-48ef-4b34-a482-996961b7e4ad)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin
shrinking /nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin/bin/trezord-go
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin/bin
patching script interpreter paths in /nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin
checking for references to /build in /nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/n8zw2f9z776s0naqgbb6lwpqq6m6gy3l-trezord-go-2.0.24-bin
```
