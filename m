From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Thu, 16 Jun 2016 07:25:58 +0000
Message-ID: <16230.c226408359@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-226408359
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the fix can be the same - you have to patch nixpkgs file https://github.com/NixOS/nixpkgs/tree/release-16.03/nixos/modules/tasks/network-interfaces.nix, add multi-user.target alongside with network.target
