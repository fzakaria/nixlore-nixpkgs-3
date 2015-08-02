From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 11:21:56 +0000
Message-ID: <9081.c127016894@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127016894
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely a routing problem. I changed the MTU from 1500 to 1000 and everything seem to be going fine now.
