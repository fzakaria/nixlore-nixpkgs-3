From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs.nix-info -c nix-info -m: Assertion `size_ < capacity_' failed
Date: Mon, 18 Nov 2019 23:39:39 +0000
Message-ID: <72034.c555261961@nixpkgs.nixlore.dev>
In-Reply-To: <72034@nixpkgs.nixlore.dev>
References: <72034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72034#issuecomment-555261961
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my own laptop's behavior, I believe this is NixOS/nix#3140. It appears that has been fixed in nix itself but a new release has not been generated & pulled into nixpkgs. Given this bug causes many example command lines from the nixpkgs manual to fail in installations with more than one channel configured, should we perhaps have a ticket tracking that which can provide an easy to find location for workarounds, etc. until NixOS catches up?
