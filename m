From: "andre-krueger" <andre-krueger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Thu, 19 Dec 2019 21:42:30 +0000
Message-ID: <68809.c567688516@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-567688516
X-GitHub-Login: andre-krueger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> @RodrigoLeiteF Other than that, try not setting `services.xserver.videoDrivers = [ "amdgpu" ];` and just keep using the default, it worked for me that way even under `nixos-19.09`, so I could at least use the system. 

I would advise against that, because for me, setting the `TearFree` option didn't work (got `BadName (named color or font does not exist)`) without setting the driver to `amdgpu` prior.

With that option, I finally have a tear free experience on Linux, with no compositor in between.
