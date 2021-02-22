From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Mon, 22 Feb 2021 00:21:11 +0000
Message-ID: <86500.c782960076@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-782960076
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jake-Gillberg You can generate `megaparsec_8_0_0`  by adding a line to the following list:

https://github.com/NixOS/nixpkgs/blob/4dfe07dadac24ae00881b6ab808d8f3627340511/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2705-L2726

If you send a PR to the `haskell-updates` branch adding this line and it is merged in, then the next time the re-generation script runs, it will create a `megaparsec_8_0_0` derivation for you.

Please feel free to open up an issue or PR to further discuss this.
