From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Tue, 21 Jan 2020 19:54:28 +0000
Message-ID: <78056.rc369210781@nixpkgs.nixlore.dev>
In-Reply-To: <78056.rc368762081@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev> <78056.rc368762081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#discussion_r369210781
X-GitHub-Login: jonringer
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

This is much preferred to having an incoherent python package set.
