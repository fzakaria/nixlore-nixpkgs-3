From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: split into common, flashback and 3
Date: Mon, 21 Jan 2019 19:47:18 +0000
Message-ID: <54415.c456181974@nixpkgs.nixlore.dev>
In-Reply-To: <54415@nixpkgs.nixlore.dev>
References: <54415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54415#issuecomment-456181974
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't people need that to use extra shell extensions in nixpkgs?
> 
> We have converged on hard-coding the typelib paths into the extension code.

Right as in [gpaste](https://github.com/NixOS/nixpkgs/blob/75f17ca4dd2d30de85179f4b70932a85b38c0954/pkgs/desktops/gnome-3/misc/gpaste/fix-paths.patch#L18), for that it would be nice if we had some sort of setup hook too.
