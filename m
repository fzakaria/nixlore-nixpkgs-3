From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Sat, 23 Apr 2016 12:26:07 +0000
Message-ID: <14860.c213732392@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-213732392
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij 

> > I do not understand what `packages` is supposed to be used for.
> 
> Multiple possible options and/or `types.listOf types.path`. See e.g. `fonts.fonts` example above, same should, imho, be done for xorg modules and other similar stuff.

I still do not understand what this is supposed to mean.  Is that a way to limit the set of packages that you can use as argument, like an enum?
