From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-image module: autoresize root
Date: Sun, 28 Aug 2016 11:52:19 +0000
Message-ID: <12625.c242970671@nixpkgs.nixlore.dev>
In-Reply-To: <12625@nixpkgs.nixlore.dev>
References: <12625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12625#issuecomment-242970671
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan7:

I'd like to merge this, but a few more issues first:
- rename `bob` to something like `virtualisation.growPartition`
- update comment at the top of `nixos/modules/virtualisation/grow-partition.nix` to reflect new state.
