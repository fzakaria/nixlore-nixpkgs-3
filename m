From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Sat, 29 Sep 2018 01:58:48 +0000
Message-ID: <47381.c425606739@nixpkgs.nixlore.dev>
In-Reply-To: <47381@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#issuecomment-425606739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47381&attempt_id=86db093d-11e3-4c37-b159-2dc2ff2bd498)

Attempted: boohu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin
shrinking /nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin/bin
patching script interpreter paths in /nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin
checking for references to /build in /nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/l5n635sbmvj0gmhfidpwci6x3qc6jpkl-boohu-0.10.0-bin
```
