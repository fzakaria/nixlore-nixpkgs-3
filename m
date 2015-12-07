From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Mon, 07 Dec 2015 14:26:38 +0000
Message-ID: <10450.c162538563@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-162538563
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti For what it's worth, I think it makes more sense for the env setup script that comes with nix (for nix-env-installed packages) and NixOS (for nixos-installed packages) should set up the library path by default, much like they set up $PATH. After all, everywhere but in nix installing gmp will work with Idris.
