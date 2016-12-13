From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Not sure how to reproduce) On one of my accounts, Firefox doesn't appear in the Gnome application list
Date: Tue, 13 Dec 2016 10:24:50 +0000
Message-ID: <21113.c266701807@nixpkgs.nixlore.dev>
In-Reply-To: <21113@nixpkgs.nixlore.dev>
References: <21113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21113#issuecomment-266701807
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But on NixOS `$XDG_DATA_DIRS` should be setup correctly by default: `$HOME/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share`
