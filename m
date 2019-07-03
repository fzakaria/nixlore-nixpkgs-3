From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-media-player: 2.23.0 -> 2.36.0
Date: Wed, 03 Jul 2019 00:29:50 +0000
Message-ID: <63878.r257211110@nixpkgs.nixlore.dev>
In-Reply-To: <63878@nixpkgs.nixlore.dev>
References: <63878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63878#pullrequestreview-257211110
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Added `plex-media-player = libsForQt59.callPackage <solus/plex-media-player-update>/applications/video/plex-media-player { };` to my local overlay, built, ran application, tried to click around a bit but was disappointed when a login was required. :man_shrugging: LGTM :+1:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
