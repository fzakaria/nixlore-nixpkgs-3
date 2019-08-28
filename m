From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Wed, 28 Aug 2019 22:33:59 +0000
Message-ID: <47415.c525947891@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-525947891
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Thanks. I'm already using `cabal2nix` (indirectly, via `callCabal2Nix` invoked by the `developPackage` thing in nixpkgs). But where would I make the adjustment analogous to the one suggested for the `packages` field (given that I don't have a `stack.yaml` file at all)?
