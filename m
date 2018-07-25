From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 19:24:06 +0000
Message-ID: <44092.rc205233245@nixpkgs.nixlore.dev>
In-Reply-To: <44092.rc205145749@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.rc205145749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205233245
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -11,6 +11,7 @@ rec {
>      isi686         = { cpu = cpuTypes.i686; };
>      isx86_64       = { cpu = cpuTypes.x86_64; };
>      isPowerPC      = { cpu = cpuTypes.powerpc; };
> +    isppc64le      = { cpu = cpuTypes.powerpc64le; };

It is already an Acronym, that's why I did not capitalize it. What would be your prefered way, I really do not care about changing it
