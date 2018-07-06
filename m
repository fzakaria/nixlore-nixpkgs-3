From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Fri, 06 Jul 2018 18:57:21 +0000
Message-ID: <7227.c403119334@nixpkgs.nixlore.dev>
In-Reply-To: <7227@nixpkgs.nixlore.dev>
References: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227#issuecomment-403119334
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug appears to be here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces.nix#L1056-L1065

compared to this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix#L73
