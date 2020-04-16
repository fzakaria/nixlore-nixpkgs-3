From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Thu, 16 Apr 2020 13:42:25 +0000
Message-ID: <65469.c614660768@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-614660768
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chpatrick
> 
> > Hi, it looks like on Arch there's a common package and the printer-specific PKGBUILDs don't really do much: https://aur.archlinux.org/packages/cnijfilter-common/
> > Do you think we could copy their approach instead of going through this misery for every printer? I also remember Gentoo had some kind of generic cnijfilter ebuild, but I can't find it any more.
> 
> That would be great. But it seems like that Arch Linux package is only for the 4.10 version? I.e. only for some particular printers?

If you look at what depends on this package in AUR, those packages seem to have the printer-specific versions (for example [this one](https://aur.archlinux.org/packages/cnijfilter-mx340/)). Their PKGBUILDs seem very simple.

I think @momeni wrote the PKGBUILD, maybe he could shed some light on the situation?
