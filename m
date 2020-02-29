From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Sat, 29 Feb 2020 00:03:40 +0000
Message-ID: <81284.c592784946@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-592784946
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, we should open a PR that just sets `services.accounts-daemon.enable = mkDefault true;` in the flatpak module.

I haven't because it doesn't hard depend on AccountsService for getting locales?
