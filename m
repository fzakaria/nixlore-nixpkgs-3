From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.16 -> 2.5.17
Date: Wed, 03 Oct 2018 21:41:53 +0000
Message-ID: <47817.c426813600@nixpkgs.nixlore.dev>
In-Reply-To: <47817@nixpkgs.nixlore.dev>
References: <47817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47817#issuecomment-426813600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47817&attempt_id=c250ee84-8c8f-4a06-922b-9f2a7f5cc74e)

Attempted: dar

Partial log (click to expand)
```
shrinking /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/bin/dar_manager
shrinking /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/bin/dar_slave
shrinking /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/bin/dar_xform
shrinking /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/bin/dar
shrinking /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/lib/libdar.so.5000.13.0
gzipping man pages under /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/lib  /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17/bin
patching script interpreter paths in /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17
checking for references to /build in /nix/store/1l9j3kg2q4bn8j0ypm9paa3846dklq9q-dar-2.5.17...
```
