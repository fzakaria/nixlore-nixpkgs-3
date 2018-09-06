From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: cleanup gmpy[2], add phe
Date: Thu, 06 Sep 2018 08:31:10 +0000
Message-ID: <46126.c419010735@nixpkgs.nixlore.dev>
In-Reply-To: <46126@nixpkgs.nixlore.dev>
References: <46126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46126#issuecomment-419010735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46126&attempt_id=9f19fd18-9a4f-4d5b-aad9-827d645ecd09)

Attempted: python3Packages.phe

Partial log (click to expand)
```
Successfully installed phe-1.4.0
/build/phe-1.4.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0/lib  /nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0/bin
patching script interpreter paths in /nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0
checking for references to /build in /nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0...
wrapping `/nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0/bin/pheutil'...
/nix/store/x8sibx4vrnra2niawl827h7852dn8xc8-python3.6-phe-1.4.0
```
