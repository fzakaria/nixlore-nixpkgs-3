From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Tue, 29 Jan 2019 02:57:53 +0000
Message-ID: <40190.c458388572@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-458388572
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not for moving kernels into their own attribute sets (breaks user config etc) but just moving them to a pkgs/top-level/kernels.nix or  pkgs/top-level/linux-kernels.nix would be nice since it is a bit hard to navigate all-packages.nix at the moment. I often need to look at kernel definitions and jumping at kernels.nix would be neat.
