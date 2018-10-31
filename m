From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Wed, 31 Oct 2018 17:27:26 +0000
Message-ID: <49080.c434776740@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-434776740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=e2658f53-137f-48b5-8f90-5d2c56cd25bf)

Attempted: hybridreverb2

Partial log (click to expand)
```
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/applications/hybridreverb2.desktop
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/pixmaps/HybridReverb2.png
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/icons/hicolor/32x32/apps/HybridReverb2.png
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/icons/hicolor/96x96/apps/HybridReverb2.png
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/man/man1/hybridreverb2.1
-- Installing: /nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/man/fr/man1/hybridreverb2.1
cp: missing destination file operand after '/nix/store/3piabi5ffyf5s3508kc74ynngqyqncz6-HybridReverb2-2.1.1/share/HybridReverb2/'
Try 'cp --help' for more information.
builder for '/nix/store/fms2ipg50m8r55mymwi5gzakdq3ff17x-HybridReverb2-2.1.1.drv' failed with exit code 1
error: build of '/nix/store/fms2ipg50m8r55mymwi5gzakdq3ff17x-HybridReverb2-2.1.1.drv' failed
```
