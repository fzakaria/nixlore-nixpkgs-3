From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Fri, 23 Feb 2018 11:26:29 +0000
Message-ID: <34957.c367984068@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367984068
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Referring to %h/.config/syncthing/config.xml in the context of a systemd unit should refer to the right file.

Really? Wouldn't the config be in `/etc/xdg` or something like that if it runs under root?

> But I'm learning towards @fpletz's suggestion here - this way there are no surprises.

And how should we deal with the `synthing-inotify` package then? Is there somthing similar to `mkRemovedOptionModule` for packages?
