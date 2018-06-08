From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.8.1 -> 0.8.2
Date: Fri, 08 Jun 2018 06:25:26 +0000
Message-ID: <41658.c395660720@nixpkgs.nixlore.dev>
In-Reply-To: <41658@nixpkgs.nixlore.dev>
References: <41658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41658#issuecomment-395660720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41658&attempt_id=15d34409-ff3f-4e97-90b7-a1444b5c67a1)

Attempted: securefs

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2/bin/securefs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2
shrinking /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2/bin/securefs
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2/bin
patching script interpreter paths in /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2
checking for references to /build in /nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2...
/nix/store/vgr4f6xl8f23aj7ynmfcf64ig3n12w8r-securefs-0.8.2
```
