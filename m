From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Mon, 16 Dec 2019 15:33:00 +0000
Message-ID: <73812.c566111494@nixpkgs.nixlore.dev>
In-Reply-To: <73812@nixpkgs.nixlore.dev>
References: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812#issuecomment-566111494
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this with installing from ISO, I think it is from this step: https://github.com/NixOS/nixpkgs/blob/de1cbcc69234d9301eb60bf8b074239f703f4d0e/nixos/modules/installer/tools/nixos-install.sh#L95-L97 and I have checked with an install mounted at `/newsys` instead of `/mnt`, that ends up having `/newsys/nixos/nix/var/nix/profiles`
