From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jackett is broken: Incorrect Mono Version
Date: Sat, 08 Sep 2018 22:47:20 +0000
Message-ID: <46371.c419677790@nixpkgs.nixlore.dev>
In-Reply-To: <46371@nixpkgs.nixlore.dev>
References: <46371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46371#issuecomment-419677790
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I'm loading it using the service module, it seems to be requiring the latest.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/jackett.nix
