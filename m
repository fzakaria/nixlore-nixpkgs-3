From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-2fa: Init at 1.1.0
Date: Wed, 26 Sep 2018 09:34:46 +0000
Message-ID: <47384.c424650652@nixpkgs.nixlore.dev>
In-Reply-To: <47384@nixpkgs.nixlore.dev>
References: <47384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47384#issuecomment-424650652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47384&attempt_id=20b78daf-1793-4332-bdc6-8e20c3e4138a)

Attempted: go-2fa

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin
shrinking /nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin/bin/2fa
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin/bin
patching script interpreter paths in /nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin
checking for references to /build in /nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vdjijicfmyvqzn6n5g1phwav0ghsk4gz-2fa-1.1.0-bin
```
