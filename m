From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel should be able to accept git URLs for channel paths
Date: Tue, 22 Nov 2016 09:19:37 +0000
Message-ID: <20376.c262187808@nixpkgs.nixlore.dev>
In-Reply-To: <20376@nixpkgs.nixlore.dev>
References: <20376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20376#issuecomment-262187808
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set up [NixOS with a local nixpkgs checkout instead of channels](http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html). Upgrading then becomes
```
cd $NIXPKGS
git pull
nixos-rebuild switch
```
It would be nice for official support.
