From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async_generator: fix build on python3.5
Date: Mon, 12 Nov 2018 23:27:28 +0000
Message-ID: <50285.c438068109@nixpkgs.nixlore.dev>
In-Reply-To: <50285@nixpkgs.nixlore.dev>
References: <50285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50285#issuecomment-438068109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50285&attempt_id=928944d8-8ce0-4683-ad5f-1a700492f250)

Attempted: python35Packages.async_generator

Partial log (click to expand)
```
Processing ./async_generator-1.10-py3-none-any.whl
Installing collected packages: async-generator
Successfully installed async-generator-1.10
/build/async_generator-1.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vv6nhd0l8yn55xqkffvg6f2jizv3ppb0-python3.5-async_generator-1.10
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv6nhd0l8yn55xqkffvg6f2jizv3ppb0-python3.5-async_generator-1.10/lib
patching script interpreter paths in /nix/store/vv6nhd0l8yn55xqkffvg6f2jizv3ppb0-python3.5-async_generator-1.10
checking for references to /build in /nix/store/vv6nhd0l8yn55xqkffvg6f2jizv3ppb0-python3.5-async_generator-1.10...
```
