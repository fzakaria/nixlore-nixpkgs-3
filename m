From: "klorax" <klorax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Mon, 24 Aug 2020 17:39:34 +0000
Message-ID: <76615.c679268705@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-679268705
X-GitHub-Login: klorax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a NixOS user and wasn't able to find out where you store your `knsrc` files, but while trying Kubuntu and OpenSUSE I got this problem (but for a GTK3 theme dependency). ~In Arch, where I don't have this problem, the files are stored in `/etc/xdg/` whereas in the troublesome distributions they where stored in `/usr/share/knsrcfiles/`. After making them available in `/etc/xdg/` this problem was solved.~

I don't know if this is a bug in KDE or in the distributions, just thought I share this.

**Edit:** see new comment below.
