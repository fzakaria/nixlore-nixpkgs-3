From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Mon, 29 Jul 2019 10:55:18 +0000
Message-ID: <65449.c515944751@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-515944751
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'd add a comment above the enable option explaining why it's disabled by default.

Perhaps I could do that because it implicates flatpak and a graphical environment heavily.

> add something to the option description for the GTK option saying what you just said (i.e. DE modules should enable this if it's advised by upstream).

Huh, somehow in the previous comment I thought you meant add `xdg-desktop-portal-gtk` to `extraPortals` :smile:.

The actual description of `gtkUsePortal` has
```
Defaults to <literal>false</literal> to respect its opt-in nature.
```
Only thing I can think of would be the pointer for Firefox as an example.
