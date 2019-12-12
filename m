From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Thu, 12 Dec 2019 02:09:42 +0000
Message-ID: <53843.c564817713@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564817713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would like to go with this minimalistic variant for now, running out of free time as the end of the year nears. The per-DM `autologin.session` can be added later.

Ran tests locally, all succeeding except for pantheon which appears to be stuck on https://github.com/NixOS/nixpkgs/blob/aa3fcec6deea9939784a46b555a487e95374193c/nixos/tests/pantheon.nix#L37

@GrahamcOfBorg test gnome3 gnome3-xorg lightdm sddm pantheon plasma5 xfce
