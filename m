From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 05 Jan 2021 13:27:24 +0000
Message-ID: <83434.c754635553@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754635553
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It works for me with "dav://(Gnome, Nautilus)" schema but does not with "webdav://KDE, Dolphin")
> > Could you try using "webdav://" ?
> 
> tried both schemas, same. not sure what could be wrong, tried in: dwm/gnome3.

@ivankovnatsky do you have `services.gvfs.enable = true;` enabled in you nixos config?
