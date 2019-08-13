From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam-hardware: fix uinput udev rule
Date: Tue, 13 Aug 2019 09:44:36 +0000
Message-ID: <50901.c520766929@nixpkgs.nixlore.dev>
In-Reply-To: <50901@nixpkgs.nixlore.dev>
References: <50901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50901#issuecomment-520766929
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preference would be for this pull request #49367 as the rule is added in the same file as the other related ones.
Also this file was released with an open license so it's not a problem to patch it anymore.

EDIT: https://github.com/ValveSoftware/steam-for-linux/issues/4794#issuecomment-478396216
> distros should be repackaging the udev rules for their own setup
