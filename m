From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Mon, 25 Feb 2019 13:46:13 +0000
Message-ID: <56342.c467016473@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-467016473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I didn't turn it on in the gnome wayland pr as lightdm didn't handle the duplicate gnome.desktop sesssion names

Thanks for the heads up

> #53843 turns it on (note this pr needs to be updated for pantheon).

I'll push some fixup commits to that branch so it can work for pantheon
