From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance-gtk3 crashes under wayland: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
Date: Wed, 19 Aug 2020 13:44:22 +0000
Message-ID: <67697.c676381917@nixpkgs.nixlore.dev>
In-Reply-To: <67697@nixpkgs.nixlore.dev>
References: <67697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67697#issuecomment-676381917
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `lxappearance` even supposed to work on Wayland?

Would likely be better to follow the recommendations here:
https://github.com/swaywm/sway/wiki/GTK-3-settings-on-Wayland

That also requires `programs.sway.wrapperFeatures.gtk` IIRC.

I'll close this as this issue would at least require some more information like a backtrace to be useful.
But feel free to provide additional information then we could reopen it.
