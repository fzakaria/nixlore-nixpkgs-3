From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Thu, 20 Sep 2018 17:48:40 +0000
Message-ID: <46997.c423273804@nixpkgs.nixlore.dev>
In-Reply-To: <46997@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#issuecomment-423273804
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm misunderstanding, probably no relation. The installer iso has a different menu generation entirely from the installed system.

[Around here](https://github.com/NixOS/nixpkgs/blob/aec67d299c24d0bfff6f5ae04b5c462f3d3138d9/nixos/modules/installer/cd-dvd/iso-image.nix#L49-L65) a new option can be added (class is used to get an icon in the menu).
