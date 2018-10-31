From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 19:49:31 +0000
Message-ID: <49549.c434823952@nixpkgs.nixlore.dev>
In-Reply-To: <49549@nixpkgs.nixlore.dev>
References: <49549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49549#issuecomment-434823952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49549&attempt_id=5332141e-4f45-4d3e-80e4-46d428917dcc)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr4dsas5l12wy8qzagvcdinqihf2p6i2-openjpeg-2.3.0/lib  /nix/store/jr4dsas5l12wy8qzagvcdinqihf2p6i2-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/jr4dsas5l12wy8qzagvcdinqihf2p6i2-openjpeg-2.3.0
checking for references to /build in /nix/store/jr4dsas5l12wy8qzagvcdinqihf2p6i2-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vrxn8dk591gpk88q15ig8f5m39bp43w2-openjpeg-2.3.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrxn8dk591gpk88q15ig8f5m39bp43w2-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/vrxn8dk591gpk88q15ig8f5m39bp43w2-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/vrxn8dk591gpk88q15ig8f5m39bp43w2-openjpeg-2.3.0-dev...
/nix/store/jr4dsas5l12wy8qzagvcdinqihf2p6i2-openjpeg-2.3.0
```
