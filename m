From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Wed, 26 Oct 2016 15:28:43 +0000
Message-ID: <19898.rc85150416@nixpkgs.nixlore.dev>
In-Reply-To: <19898@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r85150416
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/icommands.nix b/pkgs/tools/filesystems/irods/icommands.nix
> @@ -0,0 +1,64 @@
> [...]
> +            owner  = "irods";
> +            repo   = "irods_client_icommands";
> +            rev    = "179e8b5";
> +            sha256 = "1gmv2frg0a3y5bdf21vz1cm5qccw5dp7gp7dcwwlf5qc9a9nixm7";
> +          } )
> +        ];
> +
> +  cmakeFlags = [

A big chunk of this expression looks identical to default.nix in the same directory. Is there something sensible that could be factored out?
