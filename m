From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape, libreoffice-still: fixup to avoid needing to use old poppler
Date: Mon, 24 Sep 2018 04:46:31 +0000
Message-ID: <47261.c423876243@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261#issuecomment-423876243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47261&attempt_id=8646f96d-60a9-440c-933f-f6613d16beb7)

Attempted: inkscape

The following builds were skipped because they don't evaluate on x86_64-darwin: libreoffice-still

Partial log (click to expand)
```
copying path '/nix/store/i98x1vvd56b1pzpzpzy4g49bd0crpzbd-pangomm-2.40.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gpb3pyyarrx82350qfwmr7knm12ys4y8-gtkmm-2.24.5-dev' from 'https://cache.nixos.org'...
building '/nix/store/m72iqf1fl4n6sdfjy349l0p21mhf2s6l-inkscape-0.92.3.drv'...
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/m72iqf1fl4n6sdfjy349l0p21mhf2s6l-inkscape-0.92.3.drv' failed with exit code 254
error: build of '/nix/store/m72iqf1fl4n6sdfjy349l0p21mhf2s6l-inkscape-0.92.3.drv' failed
```
