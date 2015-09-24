From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 24 Sep 2015 08:55:24 +0000
Message-ID: <9215.c142861274@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-142861274
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or that you have some rate limiting on router.

V čet., 24. sep. 2015 6:48 dop. je oseba Wout Mertens <
notifications@github.com> napisala:

> Those are probably not failures, they just mean your internet connection is
> slow, is that possible?
>
> On Thu, Sep 24, 2015, 01:25 ariscn notifications@github.com wrote:
>
> > Just tried again from my work laptop (no prior Nix install). nix-channel
> > --update, but nix-env -qas still fails with a long list of failures:
> >
> > download-from-binary-cache.pl: still waiting for ‘
> > https://cache.nixos.org/78rf1156ac5xq8gh33jjs61xk761jadi.narinfo’ after 5
> > seconds...download-from-binary-cache.pl: still waiting for ‘
> > https://cache.nixos.org/q0y5yqjmxg8ixa665p0naw0kwn589959.narinfo’ after 5
> > seconds...download-from-binary-cache.pl: still waiting for ‘
> > https://cache.nixos.org/b8vmfi804j32fagal16lxcabh420zdda.narinfo’ after 5
> > seconds...download-from-binary-cache.pl: still waiting for ‘
> > https://cache.nixos.org/13w7qpgg6i6npbf692zy1bn56n2fyl33.narinfo’ after 5
> > seconds...download-from-binary-cache.pl: still waiting for ‘
> > https://cache.nixos.org/almi2hmxj8qay77cfyrfmvv3nsmmr1kl.narinfo’ after 5
> > seconds...
> > <more like this>
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-142758770.
> >
> > ##
>
> Wout.
> (typed on mobile, excuse terseness)
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-142810976.
