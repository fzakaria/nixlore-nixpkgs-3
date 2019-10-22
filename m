From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dde-kwin: init at 5.0.0
Date: Tue, 22 Oct 2019 21:12:13 +0000
Message-ID: <71614.c545157799@nixpkgs.nixlore.dev>
In-Reply-To: <71614@nixpkgs.nixlore.dev>
References: <71614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71614#issuecomment-545157799
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo Do you have any idea what `-L/usr/X11R6/lib64` is supposed to be?
> 
> > perhaps the X11R6 is a debianism?

Probably it refers to the location where X11 libraries used to be installed some years ago. As far as I known it is not used anymore and can be ignored. It does not exist in none of my linux installations, including Deepin Linux, Ubuntu, Archlinux, and Fedora.

See the section **The /usr/X11R6 directory** in https://wiki.debian.org/Xorg69To7
