From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 21:43:12 +0000
Message-ID: <18658.c247716139@nixpkgs.nixlore.dev>
In-Reply-To: <18658@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#issuecomment-247716139
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/manual/#sec-sources 

> On 16 Sep 2016, at 22:29, Herwig Hochleitner notifications@github.com wrote:
> 
> @bendlas commented on this pull request.
> 
> In pkgs/development/tools/profiling/systemtap/default.nix:
> 
> > @@ -0,0 +1,56 @@
> > +{ fetchurl, linuxPackages, makeWrapper, runCommand, fetchgit
> > +, elfutils, pkgconfig, gettext, stow, gnumake }:
> > +let
> > -  ## fetchgit info
> > -  url = git://sourceware.org/git/systemtap.git;
> >   I see, there is https://gitlab.com/fche/systemtap.git
> >   it's not as up-to-date as the git: uri, that might not matter much for packaging, though
> 
> do we prefer https because of firewalls?
> 
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
