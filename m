From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.4.0 -> 1.4.1
Date: Tue, 28 Aug 2018 13:18:53 +0000
Message-ID: <45706.c416580750@nixpkgs.nixlore.dev>
In-Reply-To: <45706@nixpkgs.nixlore.dev>
References: <45706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45706#issuecomment-416580750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45706&attempt_id=4104d89e-9685-42a1-befe-c320d2658d8a)

Attempted: micro

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin
shrinking /nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin/bin/micro
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin/bin
patching script interpreter paths in /nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin
checking for references to /build in /nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/a2dkn6wvwfm2c9c89ag9fygp5vpsm5a7-micro-1.4.1-bin
```
