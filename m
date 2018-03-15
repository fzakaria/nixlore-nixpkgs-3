From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Thu, 15 Mar 2018 21:49:51 +0000
Message-ID: <31268.c373534029@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-373534029
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas Hehe, I don't think I can be considered an original sponsor, especially since my initial statement about all this was literally "I'm not fond of this." :smiley:

For my part I don't have any strong opinion except that I insist on it being possible (in a reasonably easy way) to have a NixOS system that does not require a desktop or window manager configuration at the system level since I configure those through Home Manager (boiling down to `~/.xsession`). From my point of view @Ma27 addressed those concerns, which I appreciate. And although the test issues brought up by @aszlig seem concerning I can't tell what the best solution is.

To be honest, I've never explicitly used `services.xserver.desktopManager` and `services.xserver.windowManager` and have only a vague idea of what their `.default` options actually do. So I think it is for the great benefit of everybody that I respectfully decline from taking on maintainership.
