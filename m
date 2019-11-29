From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway crashed after `nixos-rebuild switch`
Date: Fri, 29 Nov 2019 13:14:26 +0000
Message-ID: <74626.c559786246@nixpkgs.nixlore.dev>
In-Reply-To: <74626@nixpkgs.nixlore.dev>
References: <74626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74626#issuecomment-559786246
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come that dbus.socket changed, can you provide full log of nixos-rebuild switch?

@domenkozar I can investigate this later but this shouldn't happen regardless of that fact.

**Update:** Had a look and `dbus.socket` doesn't actually change - seems like another unit is causing this.
