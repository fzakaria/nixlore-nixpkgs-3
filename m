From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Mon, 18 May 2015 18:28:07 +0000
Message-ID: <7890.c103162132@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890#issuecomment-103162132
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXQt is a lightweight desktop (http://lxqt.org/).
There are a couple issues with these packages which I haven't solved yet.  In particular:
1. one of the items in the panel menu isn't display, although it's clickable
2. the audio volume applet displays the wrong icon
3. when using xmonad, the panel's program list is empty
4. when using openbox, pressing Alt+Tab often leaves the list of programs open until I press another key (but this might be specific to my system, because I've remapped the Alt key with xmodmap)
