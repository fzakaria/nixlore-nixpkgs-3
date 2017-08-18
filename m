From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Fri, 18 Aug 2017 19:09:26 +0000
Message-ID: <27535.c323437066@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-323437066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did on my last laptop to manage this was run a squid proxy locally and point everything to it. When I changed networks/needed to change proxies, a script would rewrite its upstream proxy setting and restart it.

I'm still working out how to make that happen on Nix.
