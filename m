From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto upgrade doesn't work when there is more than one channel
Date: Mon, 03 Feb 2020 03:33:25 +0000
Message-ID: <79010.c581222326@nixpkgs.nixlore.dev>
In-Reply-To: <79010@nixpkgs.nixlore.dev>
References: <79010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79010#issuecomment-581222326
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm.  This all seems to be working fine with my configuration.  
FWIW, I put my [channels](https://github.com/evanjs/nixos_cfg/blob/463e6267d88ee3fff1b98517615a2e02a19fb914/config/new-modules/channels.nix) into `packageOverrides` and reference them via e.g. `pkgs.nixpkgs-unstable.gitkraken`.

Auto upgrade does seem to be working fine for me.

Ahhh wait, do you mean channels via `nix-channel`? In that case, I only have `nixos`.
