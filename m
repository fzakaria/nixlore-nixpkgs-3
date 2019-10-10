From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 10 Oct 2019 23:01:47 +0000
Message-ID: <70840.c540833260@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#issuecomment-540833260
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good catches indeed. I did notice the 0 tests ran, but have no idea why I thought nothing of it.

`doCheck` is now false, and the test dependencies have been removed.

Out of curiosity, would it be possible to do the network tests in the check stage? Something like the [bittorrent test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/bittorrent.nix).
