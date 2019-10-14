From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 03:36:59 +0000
Message-ID: <71092.c541493409@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#issuecomment-541493409
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for sending this PR.

I don't quite understand why `arion-compose` can't just be used from `haskellPackages.arion-compose`.  Why is this additional `arion` derivation needed?  It also seems somewhat fishy to rely on a "magic" file `./cabal2nix-arion-compose.nix` that makes the derivation do something slightly different depending on whether or not it exists.
