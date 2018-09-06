From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.3 -> 2.6.1
Date: Thu, 06 Sep 2018 20:28:52 +0000
Message-ID: <46200.c419230438@nixpkgs.nixlore.dev>
In-Reply-To: <46200@nixpkgs.nixlore.dev>
References: <46200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46200#issuecomment-419230438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46200&attempt_id=086f32be-bbe7-4074-ba19-2083dc615caa)

Attempted: rednotebook

Partial log (click to expand)
```
/build/source
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1/lib  /nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1/bin
patching script interpreter paths in /nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1
checking for references to /build in /nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1...
wrapping `/nix/store/kz33jgm3mp2igxly3c17hcnp32gwajhr-rednotebook-2.6.1/bin/rednotebook'...
```
