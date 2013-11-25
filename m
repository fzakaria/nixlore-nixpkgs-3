From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Mon, 25 Nov 2013 07:33:51 +0000
Message-ID: <1224.c29182235@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29182235
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know how you can create a new install live cd? cd into the nixos directory of a nixpkgs checkout, then run: nix-build -A iso_minimal ./release.nix or such.
Additional options such as the black list can be added to 'modules/installer/cd-dvd/./installation-cd-base.nix' for testing easily. If you don't have nix installed I can give you SSH access on my server so that you can build the isos there (join irc.freenode -> channel nixos in that case and ping me)
