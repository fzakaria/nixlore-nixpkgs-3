From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Mon, 13 Jul 2026 17:47:41 +0000
Message-ID: <539572.rc3572902068@nixpkgs.nixlore.dev>
In-Reply-To: <539572.patch.2a6c58c554cf@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev> <539572.patch.2a6c58c554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#discussion_r3572902068
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713174741.uoj1xLqASbSfGOnthj5sTlmZU6llRqOcjrppkdVi1Rw@z>

> diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
> @@ -16,17 +16,17 @@ let
> [...]
> +        }
> +    }
> +  '';
>  in
>  stdenvNoCC.mkDerivation rec {
> -  version = "3.0.12";
>    pname = "minion";
> +  version = "3.0.12";

why did this change lines?
