From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update btsync to resilio
Date: Sat, 17 Dec 2016 22:40:00 +0000
Message-ID: <19436.c267791727@nixpkgs.nixlore.dev>
In-Reply-To: <19436@nixpkgs.nixlore.dev>
References: <19436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19436#issuecomment-267791727
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resilio Sync is still fully compatible with BitTorrent Sync. So we can just change the expression name, rename `bittorrentSync = resilioSync` in `all-packages.nix` and I think that should take care of it just fine.

We might still have the old 1.x BTSync package though. We should probably nuke it as part of this, too.
