From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Thu, 01 Aug 2019 00:02:46 +0000
Message-ID: <65449.c517066414@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-517066414
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use GNOME 3 on some machines and they too had issues with Firefox open file dialog.

That is no longer a issue

> Also GNOME was very slow to start a session, as if something timeouted. Given that maybe we should disable it for GNOME by default?

I think I've noticed this in https://github.com/NixOS/nixpkgs/pull/65291 so perhaps there was an issue before this. At any rate portals should be enabled for GNOME, so that is just an issue we should be able to fix in #65291. That also makes me assume that you have flatpak enabled in addition to this?
