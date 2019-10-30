From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.2.3 -> 0.2.4
Date: Wed, 30 Oct 2019 14:36:31 +0000
Message-ID: <72212.rc340653392@nixpkgs.nixlore.dev>
In-Reply-To: <72212.patch.5dd2410bdccd@nixpkgs.nixlore.dev>
References: <72212@nixpkgs.nixlore.dev> <72212.patch.5dd2410bdccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72212#discussion_r340653392
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -5,20 +5,20 @@
> [...]
>      repo = "objects";
> -    rev = "v1.0.11";
> -    sha256 = "1bh7mngpqnhzwnhhawq5y3a6hbvwxis2yagk4dcmc4w1fifq2y66";
> +    rev = "v1.0.12";
> +    sha256 = "0vfhyldc8nfvkg4d9kry669haxz2165walbxzgza7pqpnd7aqgrf";
>    };
>  
>    title-sequences-src = fetchFromGitHub {

The CMakeLists.txt for the 0.2.4-release requires version 0.1.2c of the title sequences.
