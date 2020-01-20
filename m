From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Mon, 20 Jan 2020 23:59:04 +0000
Message-ID: <78056.rc368762081@nixpkgs.nixlore.dev>
In-Reply-To: <78056.patch.8c6f35a60713@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev> <78056.patch.8c6f35a60713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#discussion_r368762081
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/platformio/core.nix b/pkgs/development/arduino/platformio/core.nix
> @@ -47,25 +49,25 @@ let
> [...]
> +    sha256 = "10v9jw1zjfqr3wl6kills3cfp0ky7xbm1gc3z0n57wrqbc6cmz95";
>    };
>  
>    propagatedBuildInputs =  [
>      bottle click colorama git lockfile
>      pyserial requests semantic-version
> -    tabulate
> +    tabulate pyelftools marshmallow2

You can use this patch to use marshmallow3: https://github.com/NixOS/nixpkgs/pull/76742/files#diff-49c02924ff146dbf06ebbdb056ae1759R82
