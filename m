From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update message to reflect nix 2.0 availability of imperative nix-update
Date: Sun, 04 Mar 2018 10:49:18 +0000
Message-ID: <36123.rc172044485@nixpkgs.nixlore.dev>
In-Reply-To: <36123.patch.5ad9c8d6db3a@nixpkgs.nixlore.dev>
References: <36123@nixpkgs.nixlore.dev> <36123.patch.5ad9c8d6db3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36123#discussion_r172044485
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -8,6 +8,9 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
>  
>      - If you are running NixOS, use `nixos-rebuild' to upgrade your system.
>  
> +    - Alternatively, with Nix > 2.0 you can use `nix upgrade-nix' to imperatively

"you can use" to "can be used" in both lines
