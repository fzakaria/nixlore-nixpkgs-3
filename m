From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Wed, 19 Feb 2020 07:45:11 +0000
Message-ID: <80142.c588080077@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-588080077
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, I give up. `NIX_SSHOPTS` doesn't work at all for me, I can't pass any SSH arguments even to `nix-build`. `/root/.ssh/config` and `/etc/ssh/ssh_config` both work for me though.
