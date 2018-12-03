From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.29.1 -> 1.31.1
Date: Mon, 03 Dec 2018 21:32:46 +0000
Message-ID: <51475.c443878273@nixpkgs.nixlore.dev>
In-Reply-To: <51475@nixpkgs.nixlore.dev>
References: <51475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51475#issuecomment-443878273
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this.
> One remarks though: this module is doing things wrong, somewhat.
> `mediawiki` should be a derivation (ie package) living under pkgs, and the service module should rely on this pkgs. At least that's how the majority of service modules are written.
> (plus it would allow some on non-nixos or with a different setup to still install mediawiki through nix without automatically setting it up as a service)

I'm happy to do this but to be honest that's probably above my 'pay grade' with respect to doing it properly in a timely manner (I'm still very much at the 'cargo cult'-stage of NixOS contributions).

I'm happy to do this and raise another PR with this change and maintain the new package after this one is pushed.

I just wanted to get the update in as it was with the minimal changes for obvious reasons.
