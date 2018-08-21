From: "cah6" <cah6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting "secret key is corrupt" on most commands
Date: Tue, 21 Aug 2018 13:39:33 +0000
Message-ID: <45339.c414677181@nixpkgs.nixlore.dev>
In-Reply-To: <45339@nixpkgs.nixlore.dev>
References: <45339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45339#issuecomment-414677181
X-GitHub-Login: cah6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gahh forgot that some keys were there. Looks like at some point my nix.conf lost a line and so it became 
```
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= ryantrinkle.com-1:JJiAKaRv9mWgpVAz8dwewnZe0AzzEAzPkagE9SP5NWI=binary-caches = https://cache.nixos.org https://nixcache.reflex-frp.org
```
instead of 
```
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= ryantrinkle.com-1:JJiAKaRv9mWgpVAz8dwewnZe0AzzEAzPkagE9SP5NWI=
binary-caches = https://cache.nixos.org https://nixcache.reflex-frp.org
```
Thanks for the replies! Feel free to resolve this however you want.
