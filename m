From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Tue, 18 Nov 2014 09:41:18 +0000
Message-ID: <5021.c63444433@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63444433
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix.proxy could default to the value of networking.proxy. Or we could just deprecate nix.proxy (via nixos/modules/rename.nix), I'm not sure if there is a use case for a separate option...

I'm not sure either.
Deprecate seems reasonable enough.

I'll get back as soon as I have something (but I need to make time to do it first so not right now :)

Cheers,
