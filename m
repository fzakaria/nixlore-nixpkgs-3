From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Thu, 06 Dec 2018 15:57:21 +0000
Message-ID: <51044.c444921889@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-444921889
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure this is the best way to do it however. I've also noticed though seahorse that my keyring doesn't seems to unlock at startup so that might not by a nextcloud problem, even though It used to work fine.

I don't know enough about the keyring to help you here. Is this a known issue? Otherwise I'd recommend to you ask in `#nixos` (or similar), maybe there are people who successfully use Gnome keyring on a non-gnome setup :)
