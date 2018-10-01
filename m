From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.0 -> 1.0.3
Date: Mon, 01 Oct 2018 19:46:28 +0000
Message-ID: <47607.c426038229@nixpkgs.nixlore.dev>
In-Reply-To: <47607@nixpkgs.nixlore.dev>
References: <47607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47607#issuecomment-426038229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47607&attempt_id=1f2dffde-7e89-4892-a1f7-43bd96a31a57)

Attempted: aws-rotate-key

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin
shrinking /nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin/bin/aws-rotate-key
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin/bin
patching script interpreter paths in /nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin
checking for references to /build in /nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/slkqxhhfc96zva3zrz3xsya9g33cdjms-aws-rotate-key-1.0.2-bin
```
