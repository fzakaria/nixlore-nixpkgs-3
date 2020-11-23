From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins: vim-which-key init
Date: Mon, 23 Nov 2020 22:56:35 +0000
Message-ID: <85121.rc529049616@nixpkgs.nixlore.dev>
In-Reply-To: <85121.rc528592381@nixpkgs.nixlore.dev>
References: <85121@nixpkgs.nixlore.dev> <85121.rc528592381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85121#discussion_r529049616
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -5920,17 +5920,6 @@ let
> [...]
> -    src = fetchFromGitHub {
> -      owner = "liuchengxu";
> -      repo = "vim-which-key";
> -      rev = "4b70b443ba5838b165f90e26f9ed628d7d05e11d";
> -      sha256 = "197rp20hngrq7qdlii0ai4vb81dlilah0q1wlil8hv3qcf4az7qr";
> -    };
> -  };
> -

@matthiasbeyer the PR got squashed, so the commit message never made it to nixpkgs.
