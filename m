From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Fri, 25 Oct 2019 11:07:11 +0000
Message-ID: <71967.c546310439@nixpkgs.nixlore.dev>
In-Reply-To: <71967@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#issuecomment-546310439
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sevanspowell Thanks for taking the time to update this!

There are a couple things above you'll need to change before this can be merged.

Also, polysemy-plugin is marked broken, so you'll have to remove this line as well (otherwise it won't get unmarked broken next time the Haskell package set is regenerated):

https://github.com/NixOS/nixpkgs/blob/e8a36cdf57193e56514aa6eeff936159372f0ace/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L7963
