From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 06:38:18 +0000
Message-ID: <554077.rc4986635734@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4986635734
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219063818.vQtRw77KAG5o3wpWcuXxYzEyVAZYGiBS_MY0HakIhfY@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  buildInputs = [
> +    alsa-lib
> +  ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +    copyDesktopItems

please sort them alphabetical
