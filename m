From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qalculate-gtk: add icon theme
Date: Mon, 11 Nov 2019 08:44:59 +0000
Message-ID: <73171.c552347380@nixpkgs.nixlore.dev>
In-Reply-To: <73171@nixpkgs.nixlore.dev>
References: <73171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73171#issuecomment-552347380
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to quote the nixpkgs manual on icon themes in gtk applications:
> 
> > https://nixos.org/nixpkgs/manual/#ssec-gnome-packaging
> > When an application uses icons, an icon theme should be available in XDG_DATA_DIRS. The package for the default, icon-less hicolor-icon-theme contains a setup hook that will pick up icon themes from buildInputs and pass it to our wrapper. Unfortunately, relying on that would mean every user has to download the theme included in the package expression no matter their preference. For that reason, we leave the installation of icon theme on the user. If you use one of the desktop environments, you probably already have an icon theme installed.

Thanks for the hint. I was not aware of this section in the manual.

After installing `adwaita-icon-theme` globally and logging in again, the icons are working fine now.
