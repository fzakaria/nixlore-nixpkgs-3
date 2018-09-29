From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: init at 0.4
Date: Sat, 29 Sep 2018 07:37:19 +0000
Message-ID: <47414.c425624275@nixpkgs.nixlore.dev>
In-Reply-To: <47414@nixpkgs.nixlore.dev>
References: <47414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47414#issuecomment-425624275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47414&attempt_id=90bf9b3c-1f5d-4b12-a35d-fd26f663ab41)

Attempted: aws-env

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin
shrinking /nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin/bin/aws-env
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin/bin
patching script interpreter paths in /nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin
checking for references to /build in /nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/7gi1dcjvdhfh3v60d0ikckf54vi5imnl-aws-env-0.4-bin
```
