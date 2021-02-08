From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Mon, 08 Feb 2021 21:19:52 +0000
Message-ID: <83614.c775469509@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-775469509
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example from @danieldk packaging a Python package using maturin https://github.com/danieldk/nix-packages/blob/81b8444e6864c546cd8f41f393d65fe693c27ca0/pkgs/python-modules/alpino-tokenizer/default.nix#L13

If the wheel would be moved to `dist/` in the `buildPhase`, then `pipInstallHook` could be used.
