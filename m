From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 depends on qt4
Date: Fri, 19 Feb 2016 12:17:41 +0000
Message-ID: <13113.c186194243@nixpkgs.nixlore.dev>
In-Reply-To: <13113@nixpkgs.nixlore.dev>
References: <13113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13113#issuecomment-186194243
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it not stand to reason that if you install a qt4 application in kde5 that pkgs.qt4 is pulled in and so it is unnecessary to specify it here?

Unfortunately, no, Nix doesn't install dependencies into the environment, just the store.

> AFAIK it's common for today's KDE5 apps to still use Qt4, unfortunately.

The default package set installs Qt 4 applications, so you have Qt 4 applications installed.
