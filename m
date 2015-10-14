From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift needs gtk python package
Date: Wed, 14 Oct 2015 23:52:18 +0000
Message-ID: <10329.c148235875@nixpkgs.nixlore.dev>
In-Reply-To: <10329@nixpkgs.nixlore.dev>
References: <10329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10329#issuecomment-148235875
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://nixos.org/channels/, it looks like nixpkgs-unstable is at
d6d88aa and nixos-unstable is at e916273 (which is older than
nixpkgs-unstable).  I'm assuming you're on nixos-unstable.  The
redshift fixes are only a handful of commits ahead of nixos-unstable
currently, but nixpkgs-unstable has them if you want to use that
channel instead.

(There's a separate open bug about the unstable channels being a bit
stale currently.)

I don't have a nice way to find Nix expression sources.  If you're
looking for the package name, git grep 'name = "..."', if you're
looking for the attribute name, search all-packages.nix...

On Wed, 14 Oct 2015 15:39:49 -0700
Tomasz Czyż notifications@github.com wrote:

> @khumba thanks for pointing at this (I was looking for redshift issues but forgot to removed "open" filter), sorry about that.
> 
> I'm not sure, I use unstable so I think it should be already there but I'll test more over next days.
> 
> Is there any easy way to "go" from package name to nix expression (to check it)?
