From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-beta: 1.0-beta.2 -> 1.0-rc1
Date: Sun, 03 Feb 2019 18:20:57 +0000
Message-ID: <55117.c460075160@nixpkgs.nixlore.dev>
In-Reply-To: <55117@nixpkgs.nixlore.dev>
References: <55117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55117#issuecomment-460075160
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Only if you want to have the most recent version and a few extra packages for Wayland that aren't in nixpkgs yet (AFAIK/IIRC).

Yeah, this is spot on - https://github.com/colemickens/nixpkgs-wayland - the README example snippet includes some one-liner descriptions of the additional packages included as well, though they're increasingly having stable releases and are appearing in nixpkgs thanks to @primeos etc. Overtime the overlay will probably just be used by people wanting to run HEAD builds.

(Also, I use Sway as a daily driver. It's mostly okay, I'm willing to make compromises to get Wayland+mixed DPI support)
