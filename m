From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.7 -> 3.3.8
Date: Tue, 01 May 2018 08:08:21 +0000
Message-ID: <39800.c385621538@nixpkgs.nixlore.dev>
In-Reply-To: <39800@nixpkgs.nixlore.dev>
References: <39800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39800#issuecomment-385621538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39800&attempt_id=96f52d0e-b85b-42fe-aed8-2cfefdc86622)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/bin/arangosh
shrinking /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/bin/arangovpack
shrinking /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/sbin/arangod
gzipping man pages under /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/bin  /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/sbin
patching script interpreter paths in /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8
checking for references to /build in /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8...
moving /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/sbin/* to /nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8/bin
/nix/store/9v5zwlwxxk5akankjbrspij0r495izy7-arangodb-3.3.8
```
