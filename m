From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Wed, 23 Jun 2021 14:39:43 +0000
Message-ID: <81815.c866896665@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-866896665
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [angelscript](http://angelcode.com/angelscript/) actually! (which looks very nice, I might use it for some of my own projects...)
> so we could use the `angelscript` package in nixpkgs to run them

I think devendoring angelscript would be a good idea if it's feasible, yeah.

> Should we contact them?

We can certainly ask! :smile: 

---

I patched in SDL_GetPrefPath and wrote a wrapper that copies the example cfg to the appropriate place if it's missing. It should work "from the store" now. LMK what you think.

[package-1tracker.txt](https://github.com/NixOS/nixpkgs/files/6702660/package-1tracker.txt)
