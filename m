From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Sat, 14 Oct 2017 06:52:00 +0000
Message-ID: <30330.rc144688079@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.8ba84deeaa18@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.8ba84deeaa18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144688079
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # Extra path to the Home Manager modules. If set then this path will
> +  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
> +  # `$HOME/.nixpkgs/home-manager/modules`.
> +, modulesPath ? null
> +}:
> +
> +stdenv.mkDerivation rec{

Space after ```rec ```
