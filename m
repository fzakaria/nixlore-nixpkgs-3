From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "With-packages" wrapper for GHC does not wrap Haddock
Date: Thu, 15 Mar 2018 07:03:09 +0000
Message-ID: <36976.c373280978@nixpkgs.nixlore.dev>
In-Reply-To: <36976@nixpkgs.nixlore.dev>
References: <36976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36976#issuecomment-373280978
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it might be as simple as adding haddock to the loop in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/with-packages-wrapper.nix#L64

Or at least something very similar that sets -B correctly.
