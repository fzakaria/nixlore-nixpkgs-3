From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus is broken on Xfce
Date: Mon, 31 Oct 2016 15:12:10 +0000
Message-ID: <19750.c257320647@nixpkgs.nixlore.dev>
In-Reply-To: <19750@nixpkgs.nixlore.dev>
References: <19750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19750#issuecomment-257320647
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just taffybar (haskell-dbus) which can't handle semicolons in `DBUS_SESSION_BUS_ADDRESS`. I posted a possible workaround to the [mailing list](http://lists.science.uu.nl/pipermail/nix-dev/2016-October/thread.html#21986).
