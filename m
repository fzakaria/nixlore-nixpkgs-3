From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Tue, 11 Dec 2018 14:19:55 +0000
Message-ID: <48637.c446218247@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-446218247
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to have #21860
> See https://wiki.gnome.org/Projects/GnomeKeyring/Pam for details on how the module works.

Nerd-sniping for later I guess :smile:

I've re-synced this with master and gnome 3.30 and a couple other silly things.

I tried upgrading to an unstable version of the greeter to see what's up https://github.com/NixOS/nixpkgs/pull/48637/commits/90f5df94efa52062d2a62df6eef4eb2a4e9eb461 and it required a much worse hack to get icons and such. For some reason it appeared that the override would get applied and then revert back in a second. Also no magical wingpanel resolution, but that was naive anyway.

What's interesting is that running `wingpanel -g` from within a running session works perfectly.
