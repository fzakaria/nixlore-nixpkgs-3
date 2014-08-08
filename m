From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: haskell xorshift
Date: Fri, 08 Aug 2014 07:57:58 +0000
Message-ID: <3483.c51573469@nixpkgs.nixlore.dev>
In-Reply-To: <3483@nixpkgs.nixlore.dev>
References: <3483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3483#issuecomment-51573469
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monocell, `cabal2nix` has several mechanisms to tweak the generated output. Check out the modules `Names.hs`, `Flags.hs`, and `Postprocess.hs` in https://github.com/NixOS/cabal2nix/tree/master/src/Cabal2Nix for real-live examples.

About gloss-raster: I believe the `--jailbreak` flag would generate a build for gloss-raster that would succeed.
