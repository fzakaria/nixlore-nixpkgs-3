From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: init at v2.23.0
Date: Thu, 16 May 2019 09:14:27 +0000
Message-ID: <61513.rc284612233@nixpkgs.nixlore.dev>
In-Reply-To: <61513.rc284458345@nixpkgs.nixlore.dev>
References: <61513@nixpkgs.nixlore.dev> <61513.rc284458345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61513#discussion_r284612233
X-GitHub-Login: zimbatm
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

fixed
