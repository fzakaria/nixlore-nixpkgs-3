From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: jailbreak & fix tests
Date: Tue, 15 May 2018 02:02:47 +0000
Message-ID: <40535.c389018928@nixpkgs.nixlore.dev>
In-Reply-To: <40535@nixpkgs.nixlore.dev>
References: <40535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40535#issuecomment-389018928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40535&attempt_id=4bb14575-0a8f-40f1-9256-adcd65c376ad)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pysi9a5cshbkidvz5i688j2p8mrfmii5-hnix-0.5.1/lib  /nix/store/pysi9a5cshbkidvz5i688j2p8mrfmii5-hnix-0.5.1/bin
patching script interpreter paths in /nix/store/pysi9a5cshbkidvz5i688j2p8mrfmii5-hnix-0.5.1
checking for references to /build in /nix/store/pysi9a5cshbkidvz5i688j2p8mrfmii5-hnix-0.5.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/v2b80zy5wc5n5k3gx7ab2vhkhv241k0f-hnix-0.5.1-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v2b80zy5wc5n5k3gx7ab2vhkhv241k0f-hnix-0.5.1-doc
checking for references to /build in /nix/store/v2b80zy5wc5n5k3gx7ab2vhkhv241k0f-hnix-0.5.1-doc...
/nix/store/pysi9a5cshbkidvz5i688j2p8mrfmii5-hnix-0.5.1
```
