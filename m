From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Sun, 12 Mar 2017 23:05:07 +0000
Message-ID: <23253.c285985034@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-285985034
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aliceml returned this gem:
> 
> aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
> 
> There are many other issues; my recommendation would be to tell upstream to fix their system first and get it out of Nix. After it's fixed, it can be repackaged. The quality is just not there to have people look at this mess.

I was the maintainer of the aliceml package. I don't use Nix anymore and would suggest removing it if recent Nix changes have broken it.
