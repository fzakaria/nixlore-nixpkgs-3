From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plex Media Server
Date: Thu, 16 Apr 2015 22:32:09 +0000
Message-ID: <7418.c93854065@nixpkgs.nixlore.dev>
In-Reply-To: <7418@nixpkgs.nixlore.dev>
References: <7418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7418#issuecomment-93854065
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge yet. I'm waiting to hear back from the Plex guys on whether or not the `Resources` directory is meant to be read-only. (As mentioned in [this tweet](https://twitter.com/plexapp/status/588779473635409920).)

If this is the case (and I really hope it is), then the `Resources` dir problem doesn't exist and some of the hacks employed in this package will be unnecessary.
