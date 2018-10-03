From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.6 -> 14.0.1
Date: Wed, 03 Oct 2018 12:50:34 +0000
Message-ID: <47749.c426625584@nixpkgs.nixlore.dev>
In-Reply-To: <47749@nixpkgs.nixlore.dev>
References: <47749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47749#issuecomment-426625584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47749&attempt_id=9fba4a0b-1268-4fb7-b5ea-83419fc56800)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n4946pb8nlbmxk621cmznqhir31cms2k-nextcloud-14.0.1
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4946pb8nlbmxk621cmznqhir31cms2k-nextcloud-14.0.1/lib
patching script interpreter paths in /nix/store/n4946pb8nlbmxk621cmznqhir31cms2k-nextcloud-14.0.1
checking for references to /build in /nix/store/n4946pb8nlbmxk621cmznqhir31cms2k-nextcloud-14.0.1...
/nix/store/n4946pb8nlbmxk621cmznqhir31cms2k-nextcloud-14.0.1
```
