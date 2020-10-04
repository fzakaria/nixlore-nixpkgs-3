From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance-gtk3 crashes under wayland: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
Date: Sun, 04 Oct 2020 14:31:00 +0000
Message-ID: <67697.c703264157@nixpkgs.nixlore.dev>
In-Reply-To: <67697@nixpkgs.nixlore.dev>
References: <67697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67697#issuecomment-703264157
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Oh no problem :smile: 

Yeah, it probably wouldn't make any sense to reopen this. It seems to be an issue upstream; I'm not exactly sure where though (lxapperance, GDK, libX11, XWayland...) so I'll look into it some more. It looks like there's a similar issue for lxapperance open [here](https://sourceforge.net/p/lxde/bugs/933/), and it might have the same root cause.
