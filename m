From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Mon, 05 Sep 2016 16:54:43 +0000
Message-ID: <16514.c244785763@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244785763
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better than a reboot. I think it's fair to expect restart of desktop
manager on stable upgrade.

On Mon, Sep 5, 2016, 18:50 Vladimír Čunát notifications@github.com wrote:

> change dbus to restart on package change
> 
> This option isn't working very well. We had that before, and it was
> killing xfce4-session at least (and I see no indication of that being
> fixed).
> 
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244785105,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAHtg18HhICvG3BXbjLS9OslOEXe4DGnks5qnEg_gaJpZM4I-iQB
> .
