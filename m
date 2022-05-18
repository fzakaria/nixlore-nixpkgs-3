From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove carnix from the nixpkgs manual
Date: Wed, 18 May 2022 00:58:09 +0000
Message-ID: <57235.c1129458546@nixpkgs.nixlore.dev>
In-Reply-To: <57235@nixpkgs.nixlore.dev>
References: <57235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57235#issuecomment-1129458546
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


[carnix](https://github.com/nix-community/carnix) has been archived so it should be removed from the manual
the most popular ones for out of nixpkgs usage are [naersk](https://github.com/nix-community/naersk) and [cargo2nix](https://github.com/cargo2nix/cargo2nix) while `rustPlatform.buildRustPackage` is used in nixpkgs

https://nixos.org/manual/nixpkgs/unstable/#compiling-rust-crates-using-nix-instead-of-cargo
