From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: Fix modprobe configuration manpage link
Date: Mon, 06 Jul 2020 15:55:37 +0000
Message-ID: <81224.r443204656@nixpkgs.nixlore.dev>
In-Reply-To: <81224@nixpkgs.nixlore.dev>
References: <81224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81224#pullrequestreview-443204656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, one final nit: 

The commit message should probably start with `nixos/modprobe:` instead of `nixos/boot.extraModprobeConfig:`, because the module you are editing is modprobe.nix.
