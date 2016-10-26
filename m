From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 3.12.63 -> 3.12.66
Date: Wed, 26 Oct 2016 21:14:16 +0000
Message-ID: <19893.rc85221941@nixpkgs.nixlore.dev>
In-Reply-To: <19893.rc85219214@nixpkgs.nixlore.dev>
References: <19893@nixpkgs.nixlore.dev> <19893.rc85219214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19893#discussion_r85221941
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-3.12.nix b/pkgs/os-specific/linux/kernel/linux-3.12.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "3.12.63";
> +  version = "3.12.66";
>    extraMeta.branch = "3.12";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/kernel/v3.x/linux-${version}.tar.xz";
> -    sha256 = "0srg7xd68n10b28c3l5qa4dx5qr84ci7fdn48wcj79y7h2s0367x";
> +    sha256 = "0srg71d68n10b28c3l5qa4dx5qr84ci7fdn48wcj79y7h2s0367x";

Pushed a fixto your branch.
