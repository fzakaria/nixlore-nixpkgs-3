From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance-gtk3 crashes under wayland: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
Date: Sun, 04 Oct 2020 13:59:52 +0000
Message-ID: <67697.c703259971@nixpkgs.nixlore.dev>
In-Reply-To: <67697@nixpkgs.nixlore.dev>
References: <67697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67697#issuecomment-703259971
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to reply, sorry :o

@MetaDark thanks for investigating this. From what you've written I'm not sure if we can do anything useful in Nixpkgs to prevent this but I can still reopen this issue if you want. Reporting this to the `lxappearance` devs might be a good starting point (or libX11/XWayland if the bug is really in [XInternAtom](https://linux.die.net/man/3/xinternatom)).
