From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Thu, 14 Feb 2019 15:37:30 +0000
Message-ID: <53672.c463673163@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463673163
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should do this multi-pronged:

1. fix our perl shebangs to not be massive: not everybody runs nix on nixos
2. apply what looks like the most likely upstream patch
