From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] mate: update to version 1.24.0
Date: Fri, 14 Feb 2020 21:30:43 +0000
Message-ID: <79939.c586480576@nixpkgs.nixlore.dev>
In-Reply-To: <79939@nixpkgs.nixlore.dev>
References: <79939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79939#issuecomment-586480576
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wouldn't it be enough to use the full path for `yelp` in the desktop file?
> 
> That's because we do it in the gnome3 module
> 
> https://github.com/NixOS/nixpkgs/blob/c2dc35e6feea0ce7fcf09d10482566c9849ceb9d/nixos/modules/services/x11/desktop-managers/gnome3.nix#L355
> 
> As stated in
> 
> > I'm pretty sure it has an impurity that it has to be in systemPackages.
> 
> That's just from remembrance though. You could try it.

The user guide works when the full path to `yelp` is used in the desktop file.

But it seems that  `yelp` in `$PATH` is needed  for 'Contents' in 'Help' menus of the applications.
