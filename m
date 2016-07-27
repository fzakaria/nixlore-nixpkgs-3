From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.gnome3.excludePackages not working?
Date: Wed, 27 Jul 2016 22:51:28 +0000
Message-ID: <17065.c235745895@nixpkgs.nixlore.dev>
In-Reply-To: <17065@nixpkgs.nixlore.dev>
References: <17065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17065#issuecomment-235745895
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling gnome3 [enables gnome3.evolution-data-server](https://github.com/NixOS/nixpkgs/blob/c78f7c4874cd3c261239cf5fb46ae1dda1c18e11/nixos/modules/services/x11/desktop-managers/gnome3.nix#L89) which brings evolution as a dependency.
