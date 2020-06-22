From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.6.0 -> 1.7.2
Date: Mon, 22 Jun 2020 21:53:34 +0000
Message-ID: <88598.c647788296@nixpkgs.nixlore.dev>
In-Reply-To: <88598@nixpkgs.nixlore.dev>
References: <88598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88598#issuecomment-647788296
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we should probably just update `xdg-desktop-portal-gtk` too, but leave flatpak on a stable release.

SGTM. @betaboon, can you include this in this PR?

> It's also rather tedious to update flatpak in nixpkgs, the previous one had lots of fallout.

We luckily already have Flatpak 1.6.3 in 20.03, so there's a chance we can backport all the needed fixes for wayland and screensharing to 20.03 :-)
