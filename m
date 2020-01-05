From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs.nix-info -c nix-info -m: Assertion `size_ < capacity_' failed
Date: Sun, 05 Jan 2020 15:53:46 +0000
Message-ID: <72034.c570923900@nixpkgs.nixlore.dev>
In-Reply-To: <72034@nixpkgs.nixlore.dev>
References: <72034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72034#issuecomment-570923900
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-2.3.1 has now reached the stable 19.09 release, making the stable release affected by this.
While it's fine for unstable to be occasionally broken, for the stable release nix should either be rolled back to 2.3 or fixed.
