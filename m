From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sun, 28 Jun 2015 11:11:36 +0000
Message-ID: <5200.c116258977@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116258977
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for sourcing .profile on X login, there is no way the shell can detect
that otherwise.

(or is there? what about instead executing the window manager from a login
shell? I suppose that's up to the session manager? Perhaps this is a bug in
there?)

On Sun, Jun 28, 2015, 10:03 AM Kirill Elagin notifications@github.com
wrote:

> Arguable the distribution (that is, NixOS in our case) is responsible for
> maintaining this kind of consistensy of user experience.
> 
> For example, Gentoo ensures that ~/.profile (and ~/.xprofile) are sourced
> by placing this
> https://github.com/gentoo/gentoo-portage-rsync-mirror/blob/master/x11-misc/slim/files/Xsession-r3#L12
> in /usr/share/slim/Xsession
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116218562.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
