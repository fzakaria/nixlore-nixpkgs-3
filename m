From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emby: DLNA components fail to start/run
Date: Fri, 24 Mar 2017 16:40:28 +0000
Message-ID: <24093.c289075732@nixpkgs.nixlore.dev>
In-Reply-To: <24093@nixpkgs.nixlore.dev>
References: <24093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24093#issuecomment-289075732
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a fair bit of debugging, I've got DLNA working now! :grinning: 

The problem originates with our currently outdated copy of "/etc/protocols", see my comment on one of the PR's addressing this issue for an explanation of how this broke things: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-289070420

Just fired up my ps4 and it had no trouble seeing my Emby server right away \o/.

What a doozy!
