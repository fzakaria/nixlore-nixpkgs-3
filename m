From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] djv: 3.1.1 -> 3.8.0, dependencies update, add VuiMuich to maintainers
Date: Sun, 27 Dec 2026 15:14:09 +0000
Message-ID: <604187.rc5066973835@nixpkgs.nixlore.dev>
In-Reply-To: <604187.patch.796761f46ef8@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev> <604187.patch.796761f46ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187#discussion_r5066973835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227151409.A0Us9KTMnnIrkPpqtOOJxCldO-OQE9GElyXtcTgPJCk@z>

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -152,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://github.com/grizzlypeak3d/tlRender";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ yzx9 ];
> +    maintainers = with lib.maintainers; [
> +      yzx9
> +      vuimuich
> +    ];

All maintainers changes should be in dedicated commit: `<package>: add vuimuich to maintainers`.
