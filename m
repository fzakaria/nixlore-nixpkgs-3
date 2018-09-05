From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Wed, 05 Sep 2018 15:35:42 +0000
Message-ID: <46103.c418776433@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418776433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46103&attempt_id=5b4ae543-8aa8-46e6-a325-55e212ec1140)

Attempted: haskellPackages.tensorflow-mnist-input-data

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/fp6v86qrabyin8lrxm8zcrpdzvsbf1p1-tensorflow-mnist-input-data-0.1.0.0-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fp6v86qrabyin8lrxm8zcrpdzvsbf1p1-tensorflow-mnist-input-data-0.1.0.0-data
checking for references to /build in /nix/store/fp6v86qrabyin8lrxm8zcrpdzvsbf1p1-tensorflow-mnist-input-data-0.1.0.0-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/7b13qcpm3sf87jz5g8cixykkk78hgl1z-tensorflow-mnist-input-data-0.1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7b13qcpm3sf87jz5g8cixykkk78hgl1z-tensorflow-mnist-input-data-0.1.0.0-doc
checking for references to /build in /nix/store/7b13qcpm3sf87jz5g8cixykkk78hgl1z-tensorflow-mnist-input-data-0.1.0.0-doc...
/nix/store/a53hbml3pfp0qjsb73m6n16ylajw8jx4-tensorflow-mnist-input-data-0.1.0.0
```
