From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 07:26:50 +0000
Message-ID: <46103.c418993014@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418993014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46103&attempt_id=54fb7fa5-c949-4559-9c7f-1bfbfe273fb4)

Attempted: haskellPackages.tensorflow-mnist

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/pxjiq3v71n6bzrgjr9xrp9228303xb8f-tensorflow-mnist-0.1.0.0-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pxjiq3v71n6bzrgjr9xrp9228303xb8f-tensorflow-mnist-0.1.0.0-data
checking for references to /build in /nix/store/pxjiq3v71n6bzrgjr9xrp9228303xb8f-tensorflow-mnist-0.1.0.0-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/fjglc800w2gcchald3q5wsmrnv3i33kz-tensorflow-mnist-0.1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fjglc800w2gcchald3q5wsmrnv3i33kz-tensorflow-mnist-0.1.0.0-doc
checking for references to /build in /nix/store/fjglc800w2gcchald3q5wsmrnv3i33kz-tensorflow-mnist-0.1.0.0-doc...
/nix/store/bp3zq3vj9a6jj9y45pcgi3j0f79w9a89-tensorflow-mnist-0.1.0.0
```
