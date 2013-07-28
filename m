From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:36:26 +0000
Message-ID: <784.c21682855@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682855
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Peter,

I just wish to clarify.

> Just pass
> 
> boost.override { taggedLayout = true; }
> 
> instead of boost to the package you're trying to build.
> 
> Pardon my ignorance, `nix-env -i boost.override { taggedLayout = true; }`
> doesn't work. Is there some other approach of doing as you specified?

^S
