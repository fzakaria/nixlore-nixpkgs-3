From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Mon, 26 Feb 2018 23:02:42 +0000
Message-ID: <34687.c368682671@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-368682671
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set myself as maintainer and merged most of your suggestions.

I'm still leaving in `xdotool` by default since a) it's used by the default configuration and b) most users are presumably still using X11. That said, I made it optional, and added an argument for adding more utilities to $PATH.

Seems to build fine for me, going to try it out on my laptop in a moment and report back with the results.
