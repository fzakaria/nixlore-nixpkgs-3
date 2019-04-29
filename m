From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-media-player has 2 .desktop files
Date: Mon, 29 Apr 2019 23:39:14 +0000
Message-ID: <60437.c487780290@nixpkgs.nixlore.dev>
In-Reply-To: <60437@nixpkgs.nixlore.dev>
References: <60437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60437#issuecomment-487780290
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue.
I think it is caused by this line https://github.com/NixOS/nixpkgs/blob/5f4a4e938ff4f87dc048689ef360dd43dea9ac42/pkgs/applications/video/plex-media-player/default.nix#L75
Would need to have more of a look but at least one of the desktop items is coming from this line and removing it would likely solve the problem
