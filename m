From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Mon, 29 Apr 2019 07:54:28 +0000
Message-ID: <60386.rc279263560@nixpkgs.nixlore.dev>
In-Reply-To: <60386.rc279209507@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev> <60386.rc279209507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#discussion_r279263560
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
> @@ -1,21 +1,17 @@
> [...]
>    };
>  
> -  goDeps = ./deps.nix;
> -
> -  outputs = [ "bin" "out" ];
> +  modSha256 = "025p891klwpid5fw4z39fimgfkwgkcwqpn5276hflzdp1hfv35ly";
>  
>    postInstall = ''

Example usage can be seen here: https://github.com/rvolosatovs/infrastructure/blob/ccd0223e732716bc17b2bafb1bfa611305b78e9d/nixos/echoip.nix#L16
