From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change ISO image defaults
Date: Thu, 22 Aug 2019 22:26:23 +0000
Message-ID: <67305.c524101262@nixpkgs.nixlore.dev>
In-Reply-To: <67305@nixpkgs.nixlore.dev>
References: <67305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67305#issuecomment-524101262
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @adisbladis.

The manual desktop file is unneeded in the graphical iso now, as the nixos documentation ships its own desktop file
* https://github.com/NixOS/nixpkgs/blob/9d9b98cdfba4e94a946da4e3abb6a9b061d8725e/nixos/modules/misc/documentation.nix#L58

We might have to link it to the desktop from `/run/current-system/sw/share/applications` though.
