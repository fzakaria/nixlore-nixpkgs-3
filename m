From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add custom options
Date: Tue, 23 Oct 2018 13:41:45 +0000
Message-ID: <48875.rc227395701@nixpkgs.nixlore.dev>
In-Reply-To: <48875.rc227378900@nixpkgs.nixlore.dev>
References: <48875@nixpkgs.nixlore.dev> <48875.rc227378900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48875#discussion_r227395701
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -341,6 +341,44 @@ in
> [...]
> +          increasing severity. Setting a certain log level will cause all
> +          messages of the specified and more severe log levels to be logged.
> +          If this parameter is omitted then error is used.
> +        ";
> +      };
> +
> +      daemon = mkOption {
> +        default = false;

Updated PR.
