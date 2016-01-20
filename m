From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Wed, 20 Jan 2016 02:58:34 +0000
Message-ID: <12339.c173070218@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173070218
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't heard of `nullOr` before, so are you referring to something like the [`package` option of the awesome package](https://github.com/NixOS/nixpkgs/blob/release-15.09/nixos/modules/services/x11/window-managers/awesome.nix#L29-L34)? If so, yeah, I like that a _lot_ better.

I'd rather go for readability and discoverability over genericity, personally, especially when there's no other use case for `extraPackages` yet.
