From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Thu, 03 May 2018 01:19:57 +0000
Message-ID: <39897.c386168004@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386168004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=43f06cce-ccd1-408c-b34d-6b7688bbdc8a)

Attempted: dbus

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9fb67681ds1wmcvpf7ka6zfm5d67xvh-dbus-1.12.8-dev/lib
patching script interpreter paths in /nix/store/z9fb67681ds1wmcvpf7ka6zfm5d67xvh-dbus-1.12.8-dev
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/czgbr2r8bjab8qm8isrnjqymsbh42p6r-dbus-1.12.8-lib/lib
patching script interpreter paths in /nix/store/czgbr2r8bjab8qm8isrnjqymsbh42p6r-dbus-1.12.8-lib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/z9j92sgqlmficr2idcbxngqsqwck9lfh-dbus-1.12.8-doc
Moving /nix/store/qp0fhii22jy4vng1hhni7vyw6w7gj6kw-dbus-1.12.8/bin/dbus-launch to /nix/store/czgbr2r8bjab8qm8isrnjqymsbh42p6r-dbus-1.12.8-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/qp0fhii22jy4vng1hhni7vyw6w7gj6kw-dbus-1.12.8/bin': Directory not empty
```
