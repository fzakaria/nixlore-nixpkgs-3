From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move nix upgrading instruction to nixpkgs manual
Date: Fri, 01 Jul 2016 09:48:53 +0000
Message-ID: <16634.c229906053@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634#issuecomment-229906053
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems automatically using a new nix to do nixos-rebuild was added in 2014, if you follow the git log for nixos/modules/installer/tools/nixos-rebuild.sh. There have been some changes along the way, the last was just before the NixOS 16.03 release. Hopefully upgrades from (very) old installations will simply Just Work from now on :-D

That's neat! So problem solved for NixOS users.

What about non-NixOS Nix users, is there a similar mechanism?
