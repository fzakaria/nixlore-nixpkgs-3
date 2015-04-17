From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5: keyboard layout control panel not enabled
Date: Fri, 17 Apr 2015 13:01:29 +0000
Message-ID: <7426.c93981124@nixpkgs.nixlore.dev>
In-Reply-To: <7426@nixpkgs.nixlore.dev>
References: <7426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7426#issuecomment-93981124
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can specify [multiple layouts](http://www.x.org/archive/X11R7.7/doc/man/man4/kbd.4.xhtml); in the end, whatever you put in `configuration.nix` is just going into `xorg.conf`.
