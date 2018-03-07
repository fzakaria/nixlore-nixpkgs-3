From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Wed, 07 Mar 2018 14:36:43 +0000
Message-ID: <33745.c371157866@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-371157866
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if bumping the initial heaps again on Hydra would do the business:  https://github.com/NixOS/nixos-org-configurations/blob/master/delft/hydra.nix#L75
