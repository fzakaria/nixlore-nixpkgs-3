From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: fix requiredPlugins
Date: Mon, 31 Dec 2018 10:13:40 +0000
Message-ID: <53113.c450628594@nixpkgs.nixlore.dev>
In-Reply-To: <53113@nixpkgs.nixlore.dev>
References: <53113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53113#issuecomment-450628594
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really related but the neovim aarch64 build is failing and apparently has [always been failing](https://hydra.nixos.org/job/nixpkgs/trunk/neovim-unwrapped.aarch64-linux), so I marked it as broken.

@GrahamcOfBorg build vimUtils.test_nvim_with_vim_nix_using_pathogen
