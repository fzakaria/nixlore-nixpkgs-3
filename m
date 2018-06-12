From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: repair postFixup phase
Date: Tue, 12 Jun 2018 09:38:43 +0000
Message-ID: <41878.c396529624@nixpkgs.nixlore.dev>
In-Reply-To: <41878@nixpkgs.nixlore.dev>
References: <41878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41878#issuecomment-396529624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41878&attempt_id=16c5a476-354b-4690-b063-a9823192a3d6)

Attempted: python3.pkgs.tensorflow

The following builds were skipped because they don't evaluate on x86_64-darwin: python.pkgs.tensorflow

Partial log (click to expand)
```
copying path '/nix/store/k64i6dlxrgjcw9xnpalbqqx4ag5vyy1h-python3.6-gast-0.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mkwqfcr51qxjdxfxzhqs0kiz4rdaim6r-python3.6-mox-0.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6hj0xl31jaahi2j9hzdnnk69xhrzfgj7-python3.6-python-dateutil-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xylybz2spi73jay1fmsij84z4kcjypf0-python3.6-python-gflags-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2dvif2dkxwmsi4f300l7aiwgb370w173-python3.6-pytz-2018.3' from 'https://cache.nixos.org'...
copying path '/nix/store/z9r670ifprlpyb1657jkf66siqq2m7lr-python3.6-termcolor-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1dnx3dxqvpsrqy180g4rbnpd51h4ldbj-python3.6-google-apputils-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/insv78r2r90zwlpii42x4nwy8gb7lwgj-python3.6-protobuf-3.5.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j8zdpmsahhdikgg034sba0dpgpipalkp-python3.6-tensorflow-1.7.1' from 'https://cache.nixos.org'...
/nix/store/j8zdpmsahhdikgg034sba0dpgpipalkp-python3.6-tensorflow-1.7.1
```
