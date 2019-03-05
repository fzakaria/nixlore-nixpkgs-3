From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Tue, 05 Mar 2019 04:49:10 +0000
Message-ID: <56423.rc262346320@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc262246800@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc262246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262346320
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +        type = types.lines;
> +        default = ''
> +          {
> +            "listeners": {},
> +            "applications": {}
> +          }
> +        '';
> +        description = "Unit configuration in JSON format.";

https://unit.nginx.org/configuration/
