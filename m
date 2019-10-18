From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: init at release-2019-10-13
Date: Fri, 18 Oct 2019 10:57:33 +0000
Message-ID: <71324.c543673068@nixpkgs.nixlore.dev>
In-Reply-To: <71324@nixpkgs.nixlore.dev>
References: <71324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71324#issuecomment-543673068
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur We might want to add https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/common/letsencrypt/default.nix#L167 as an override in the test file itself.

We _may_ also need to add sources to `$out`. cc @aszlig
