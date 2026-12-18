From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: installation fails with '.../share/applications/nvim.desktop': No such file or directory
Date: Fri, 18 Dec 2026 22:57:09 +0000
Message-ID: <603517.c7855712747@nixpkgs.nixlore.dev>
In-Reply-To: <603517@nixpkgs.nixlore.dev>
References: <603517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603517#issuecomment-7855712747
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, you could also copy https://github.com/nix-community/home-manager/blob/master/modules/programs/neovim/default.nix into your own config and change it to use `pkgs-unstable`. It is not guaranteed to work, but you don't have to update to unstable
