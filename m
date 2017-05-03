From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Wed, 03 May 2017 20:14:15 +0000
Message-ID: <25470.c299022166@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299022166
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this. `nix-build -A pythonPackages.warlock` is working correctly with https://github.com/NixOS/nixpkgs/commit/c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f.

It might help if you can provide your `/etc/nixos/configuration.nix`.
