From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.8.6 -> 2.8.7
Date: Thu, 28 Jun 2018 05:45:49 +0000
Message-ID: <42708.c400917610@nixpkgs.nixlore.dev>
In-Reply-To: <42708@nixpkgs.nixlore.dev>
References: <42708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42708#issuecomment-400917610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42708&attempt_id=ced47d78-0fa1-4834-b6e5-8a56bde89f2b)

Attempted: gdcm

Partial log (click to expand)
```
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmMSFF.so.2.8.7
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmjpeg8.so.2.8.7
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmDSED.so.2.8.7
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmCommon.so.2.8.7
shrinking /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib/libgdcmIOD.so.2.8.7
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/lib  /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7/bin
patching script interpreter paths in /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7
checking for references to /build in /nix/store/b5k2wcykj6s3j1rax851vpzyj6amqpvk-gdcm-2.8.7...
```
