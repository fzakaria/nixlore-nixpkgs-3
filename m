From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Thu, 07 Dec 2017 09:25:56 +0000
Message-ID: <32045.rc155467648@nixpkgs.nixlore.dev>
In-Reply-To: <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155467648
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,92 @@
> [...]
> +        example = ''
> +          [lircd]
> +          nodaemon = False
> +        '';
> +        description = "LIRC default options (lirc_options.conf)";
> +      };
> +
> +      config = mkOption {

Where is ```config``` used?
