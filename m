From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Haddocks with source hyperlinks unless doHscolour is false
Date: Mon, 02 Jun 2014 13:55:03 +0000
Message-ID: <2767.c44839344@nixpkgs.nixlore.dev>
In-Reply-To: <2767@nixpkgs.nixlore.dev>
References: <2767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2767#issuecomment-44839344
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why `haskellPackages_ghc704.haddock` doesn't compile any more with this patch applied. The build should have hscolour as a build input, but it does not, and I don't know why. Something is wrong here.
