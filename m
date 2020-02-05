From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:22:36 +0000
Message-ID: <79171.rc375541671@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375541671
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext-runtime/default.nix b/pkgs/development/libraries/gettext-runtime/default.nix
> @@ -84,8 +74,11 @@ stdenv.mkDerivation rec {
>  
>      homepage = https://www.gnu.org/software/gettext/;
>  
> -    maintainers = with maintainers; [ zimbatm vrthra ];
> -    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ zimbatm vrthra lsix ];
> +
> +    # licensing changes from componants to componants.

```suggestion
    # Licensing changes from component to component,
```
