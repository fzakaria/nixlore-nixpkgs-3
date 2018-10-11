From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Thu, 11 Oct 2018 01:09:24 +0000
Message-ID: <44107.c428783465@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-428783465
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can keep both, without deprecations, just like do with `users.users` and `users.extraUsers`? This will please both @oxij (for order > chaos) and @dezgeg (doesn't require action just for sake of action)

I'm more in favor of keeping NixOS "experimental" in option naming. Let the option namings evolve.
