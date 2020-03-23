From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: init at 1.0.8
Date: Mon, 23 Mar 2020 19:49:11 +0000
Message-ID: <83125.r379770565@nixpkgs.nixlore.dev>
In-Reply-To: <83125@nixpkgs.nixlore.dev>
References: <83125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83125#pullrequestreview-379770565
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You're missing `gdk-pixbuf` https://github.com/linuxmint/warp/blob/bc21860bba362a8f45bd5b2918de26019435110b/src/util.py#L7, and I believe xapp also.

Could you package this like a python app, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/lollypop/default.nix.
