From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.snapcast: init at 2.0.9
Date: Wed, 07 Nov 2018 08:04:03 +0000
Message-ID: <49591.c436537565@nixpkgs.nixlore.dev>
In-Reply-To: <49591@nixpkgs.nixlore.dev>
References: <49591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49591#issuecomment-436537565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49591&attempt_id=0efa0da9-bfcd-4305-abe9-83ac619df37d)

Attempted: python3Packages.snapcast

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.snapcast

Partial log (click to expand)
```
Installing collected packages: snapcast
Successfully installed snapcast-2.0.9
/build/snapcast-2.0.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/636hjh88l7xqc2idarff4cidwmqxr3cs-python3.6-snapcast-2.0.9
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/636hjh88l7xqc2idarff4cidwmqxr3cs-python3.6-snapcast-2.0.9/lib
patching script interpreter paths in /nix/store/636hjh88l7xqc2idarff4cidwmqxr3cs-python3.6-snapcast-2.0.9
checking for references to /build in /nix/store/636hjh88l7xqc2idarff4cidwmqxr3cs-python3.6-snapcast-2.0.9...
/nix/store/636hjh88l7xqc2idarff4cidwmqxr3cs-python3.6-snapcast-2.0.9
```
