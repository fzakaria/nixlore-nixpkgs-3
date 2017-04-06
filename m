From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome 3.22
Date: Thu, 06 Apr 2017 22:20:05 +0000
Message-ID: <17982.c292340965@nixpkgs.nixlore.dev>
In-Reply-To: <17982@nixpkgs.nixlore.dev>
References: <17982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17982#issuecomment-292340965
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set my configuration.nix to have the lines
`services.xserver.desktopManager.gnome3.enable = true;`
`environment.gnome3.packageSet = pkgs.gnome3_22;`

I still end up with GNOME `3.0` installed.

How do I install a reasonably up-to-date version of GNOME?
