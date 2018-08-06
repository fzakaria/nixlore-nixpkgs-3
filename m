From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 21:31:47 +0000
Message-ID: <44515.c410859531@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410859531
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that's the master branch of xdpacket - I have a specific dependency on liburcu [here](https://github.com/siriobalmelli/xdpacket/blob/2b3ce34633c9a8aecb72e9e2adcaede62d84f3bc/default.nix#L40).

[The 'sirio' branch](https://github.com/siriobalmelli/xdpacket/blob/6181432e84b0a29b7337acb1baa545e5c5993bc6/default.nix#L35) removes that dependency and fails to build on my machine and also [on travis](https://travis-ci.org/siriobalmelli/xdpacket/builds/412641547)
