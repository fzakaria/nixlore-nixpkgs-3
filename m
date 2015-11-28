From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cffi under virtualenv fails to compile
Date: Sat, 28 Nov 2015 21:38:48 +0000
Message-ID: <11330.c160338034@nixpkgs.nixlore.dev>
In-Reply-To: <11330@nixpkgs.nixlore.dev>
References: <11330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11330#issuecomment-160338034
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p libffi`. 

In general I recommend using `nix-shell` over `virtualenv`, but if you can't, then lookup for dependencies for the package you're trying to install in `nixpkgs` repository.
