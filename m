From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 01:48:45 +0000
Message-ID: <72860.c550104370@nixpkgs.nixlore.dev>
In-Reply-To: <72860@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#issuecomment-550104370
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think one file per test is still a good idea, some of them are slightly more complicated, recall also `python-packages.nix`. The really trivial ones could perhaps be created directly in `all-tests.nix`.
> 
> I am also not sure about the `GnomeInstalledTests` name. While it originated in GNOME project, it spread to various freedesktop projects as well.

I just wanted the function name to express that it's just for projects that use `gnome-desktop-testing`.

I will change the structure though, `python-packages.nix` was kinda a mess and `all-tests.nix` is structured that way for a similar reason.
