From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ghc not available on aarch64
Date: Wed, 18 Mar 2020 09:09:15 +0000
Message-ID: <80176.c600505521@nixpkgs.nixlore.dev>
In-Reply-To: <80176@nixpkgs.nixlore.dev>
References: <80176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80176#issuecomment-600505521
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this issue was opened the situation has changed. There's still no ghc on aarch64, but now it fails due to [the lack of aarch64 support][] in `bootPkgs` (aka `ghc863Binary`).

[the lack of aarch64 support]: https://github.com/NixOS/nixpkgs/blob/5f357b20b3b05aad591701c374ade77f470e4d89/pkgs/development/compilers/ghc/8.6.3-binary.nix#L31-L45
