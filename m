From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grsecurity: add gradm, paxctl, and pax-utils (take #2)
Date: Fri, 21 Feb 2014 19:21:18 +0000
Message-ID: <1771.c35763563@nixpkgs.nixlore.dev>
In-Reply-To: <1771@nixpkgs.nixlore.dev>
References: <1771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1771#issuecomment-35763563
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Can these get merged? I updated the packages to also properly include `maintainer` attributes (specifying me - I did not see you in `maintainers.nix` or I would have added you as well) and the correct version information in the `name` attribute. Like I said, my `gradm` package also installs correct `udev` rules and I've been using these packages successfully. So I believe these are ready to go, and improvements to mark binaries with `paxctl` can come soon afterwords (which is something I'll need).

(`gradm` of course requires some other specific improvements that require a NixOS module to set up `/etc`, but I'll be submitting something else about that soon.)
