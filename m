From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taffybar: Fix compilation with ghc882
Date: Mon, 02 Mar 2020 07:00:34 +0000
Message-ID: <81436.c593250772@nixpkgs.nixlore.dev>
In-Reply-To: <81436@nixpkgs.nixlore.dev>
References: <81436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81436#issuecomment-593250772
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison In general,  I don't think there is an easier way.

Is there anything in particular you want to regenerate the `hackage-packages.nix` for?  In general, I find that I am able to fix stuff without regenerating the `hackage-packages.nix` file, by adding overrides, etc where appropriate.
