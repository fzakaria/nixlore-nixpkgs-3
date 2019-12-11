From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.0.12 -> 6.0.14
Date: Wed, 11 Dec 2019 21:12:00 +0000
Message-ID: <74260.rc356835951@nixpkgs.nixlore.dev>
In-Reply-To: <74260.rc356777541@nixpkgs.nixlore.dev>
References: <74260@nixpkgs.nixlore.dev> <74260.rc356777541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74260#discussion_r356835951
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -92,9 +92,9 @@ in stdenv.mkDerivation {
> [...]
>    ++ [
>      ./qtx11extras.patch
> -    # Kernel 5.3 fix, should be fixed with VirtualBox 6.0.14
> -    # https://www.virtualbox.org/ticket/18911
> -    ./kernel-5.3-fix.patch
> +    # Kernel 5.4 fix, should be fixed with next upstream release
> +    # https://www.virtualbox.org/ticket/18945
> +    ./kernel-5.4-fix.patch

I never got the build completely through with the patches in that PR so unfortunately it wouldn't be sufficient to copy that PR.
