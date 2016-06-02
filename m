From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod-5.5.0.0 does not build with unstable
Date: Thu, 02 Jun 2016 16:17:29 +0000
Message-ID: <15922.c223343083@nixpkgs.nixlore.dev>
In-Reply-To: <15922@nixpkgs.nixlore.dev>
References: <15922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15922#issuecomment-223343083
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo Replace `pkgs.haskellPackages` with `pkgs.haskell.packages.ghc7103`. If you're curious, you can find each package-set-per-compiler in `pkgs/top-level/haskell-packages.nix`.
