From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable fails to start due to Ruby relocation error
Date: Sun, 27 May 2018 05:40:20 +0000
Message-ID: <41126.c392306743@nixpkgs.nixlore.dev>
In-Reply-To: <41126@nixpkgs.nixlore.dev>
References: <41126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41126#issuecomment-392306743
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seemingly fixed by removing it from my `configuration.nix`, `nixos-rebuild switch`ing, doing a `sudo nix-collect-garbage -d`, and then adding it back in and rebuilding. Not sure how this broke in the first place.
