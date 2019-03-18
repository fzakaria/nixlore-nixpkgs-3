From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colord: 1.4.2 -> 1.4.4
Date: Mon, 18 Mar 2019 02:56:46 +0000
Message-ID: <57840.rc266282085@nixpkgs.nixlore.dev>
In-Reply-To: <57840.patch.5c106fe8ec66@nixpkgs.nixlore.dev>
References: <57840@nixpkgs.nixlore.dev> <57840.patch.5c106fe8ec66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57840#discussion_r266282085
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -1,32 +1,83 @@
> [...]
>      "--localstatedir=/var"
> -    "-Denable-bash-completion=true"
> -    # TODO: man page cannot be build with docbook2x
> -    "-Denable-man=false"
> -    "-Denable-docs=false"
> +    "-Dinstalled_tests=true"
> +    "-Dlibcolordcompat=true"
> +    "-Dsane=true"

Can't remember if there were problems with sane here.
