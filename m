From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.elm-test: No such file or directory
Date: Tue, 04 Dec 2018 21:28:37 +0000
Message-ID: <45280.c444265136@nixpkgs.nixlore.dev>
In-Reply-To: <45280@nixpkgs.nixlore.dev>
References: <45280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45280#issuecomment-444265136
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elmi-to-json now builds!

@domenkozar Thanks for your suggestion! I managed to get node-elm-runner building with pnpm2nix. Do you have an example using it within nixpkgs? (nixos noob here).

The issue of patching the path to elmi-to-json remains though. Also I think I might need to also patch the path to elm in node-elm-compiler. Anyway, we're progressing!
