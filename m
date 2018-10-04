From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Thu, 04 Oct 2018 01:27:22 +0000
Message-ID: <47836.c426855627@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-426855627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=d81d2fa2-5288-44f5-9ae7-e5e5d4a1d78e)

Attempted: cpplint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0/lib  /nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0/bin
patching script interpreter paths in /nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0
checking for references to /build in /nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0...
wrapping `/nix/store/l9gwhja5lzmw8d5phmfpadj661s2dqvb-cpplint-1.3.0/bin/cpplint'...
running install tests
/nix/store/2hjlb5wim3ghl2p1r65bb49y06ckd3g1-stdenv-linux/setup: ./cpplint_unittest.py: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/mk0hj530mgsjfbs4iq4drn950xix9nwf-cpplint-1.3.0.drv' failed with exit code 126
error: build of '/nix/store/mk0hj530mgsjfbs4iq4drn950xix9nwf-cpplint-1.3.0.drv' failed
```
