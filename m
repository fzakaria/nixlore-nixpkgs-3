From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 03:42:14 +0000
Message-ID: <51195.c442695656@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-442695656
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Is there a succinct way to fetch a list of patch urls? There are ~167 patches.

You could maybe adapt 
https://github.com/NixOS/nixpkgs/blob/8a2bf1319ddc50a1234d48c6040ed2d85c7ba934/pkgs/tools/misc/grub/grub1.patches.sh 
https://github.com/NixOS/nixpkgs/blob/8a2bf1319ddc50a1234d48c6040ed2d85c7ba934/pkgs/tools/misc/grub/grub1.patches.nix
https://github.com/NixOS/nixpkgs/blob/8a2bf1319ddc50a1234d48c6040ed2d85c7ba934/pkgs/tools/misc/grub/default.nix#L20

Or an inspired idea. There could be better examples in nixpkgs btw.
