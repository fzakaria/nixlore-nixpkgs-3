From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Sun, 27 Aug 2017 16:10:32 +0000
Message-ID: <28053.c325207861@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-325207861
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reasonably certain that most remaining issues are related to `XDG_CONFIG_DIRS` missing in the dbus environment, resulting dbus not having `~/.nix-profile/share` and some other required paths for lookup. This means I can run gweather fine in my shell with `XDG_CONFIG_DIRS`, but can't start it through dbus.
