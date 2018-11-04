From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.5.5 -> 1.5.8
Date: Sun, 04 Nov 2018 07:34:01 +0000
Message-ID: <49699.rc230578398@nixpkgs.nixlore.dev>
In-Reply-To: <49699.patch.b02355b6e137@nixpkgs.nixlore.dev>
References: <49699@nixpkgs.nixlore.dev> <49699.patch.b02355b6e137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49699#discussion_r230578398
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
> @@ -22,12 +22,14 @@ let
> [...]
> -      url = "https://github.com/wacossusca34/glava.git";
> +    src = fetchFromGitHub {
> +      owner = "wacossusca34";
> +      repo = "glava";
>        rev = "v${version}";
> -      sha256 = "0mpbgllwz45wkax6pgvnh1pz2q4yvbzq2l8z8kff13wrsdvl8lh0";
> +      sha256 = "1n3m0zvdmprj3iwgbdxsnfzhc74xhhmmgb2hl34fbnzrnxc6iccw";
> +      fetchSubmodules = true;

Why are the submodules needed? Could you leave a comment with an explanation.
