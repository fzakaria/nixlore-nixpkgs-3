From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: init at v2.23.0
Date: Wed, 15 May 2019 21:27:31 +0000
Message-ID: <61513.rc284458345@nixpkgs.nixlore.dev>
In-Reply-To: <61513.patch.18ae1ecf0369@nixpkgs.nixlore.dev>
References: <61513@nixpkgs.nixlore.dev> <61513.patch.18ae1ecf0369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61513#discussion_r284458345
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,50 @@
> [...]
> +    };
> +
> +    configPath = mkOption {
> +      type = types.path;
> +      default = "${cfg.package}/lib/node_modules/cryptpad/config/config.example.js";
> +      defaultText = "\${cfg.package}/lib/node_modules/cryptpad/config/config.example.js";
> +      description = ''
> +        Path to the JavaScript configuration file.

Can you link to the upstream docs for this config file here?
