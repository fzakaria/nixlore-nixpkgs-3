From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add callCabal2Nix to haskell packages
Date: Tue, 31 Jan 2017 19:58:28 +0000
Message-ID: <22191.c276474258@nixpkgs.nixlore.dev>
In-Reply-To: <22191@nixpkgs.nixlore.dev>
References: <22191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22191#issuecomment-276474258
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that patch looks fine! One minor nitpick: other functions use the spelling `hackage2nix`, i.e. the "nix" bit isin all lower-case, so I'd prefer the spelling `callCabal2nix` over `callCabal2Nix` for the sake of consistency. Does that make sense?
