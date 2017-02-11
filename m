From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Sat, 11 Feb 2017 02:57:00 +0000
Message-ID: <12847.c279116017@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-279116017
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're enough of a gnome hacker to pursue the path of patching upstream to load its plugins from a runtime-specified path, that'd be ideal.

But, IMO, after a year, it's a perfectly fine interim solution if @bjornfor's "super build" gets added to `nixpkgs` alongside the existing `evolution` and `evolution-data-server` nix expressions.  Then users can choose for themselves whether they want to sacrifice modularity in order to get this plugin working.

Some work is still needed, since as it stands now the existing `evolution` and `evolution-data-server` values are hidden.  But I think if we can make it coexist peacefully, we can lobby for including it with a straight face.  ;-)
