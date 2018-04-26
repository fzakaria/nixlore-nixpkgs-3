From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Thu, 26 Apr 2018 20:07:59 +0000
Message-ID: <39358.rc184515296@nixpkgs.nixlore.dev>
In-Reply-To: <39358.rc184299167@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.rc184299167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r184515296
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +      pem-files = mkOption {
> +        type = types.listOf types.path;
> +        default = [];
> +        description = "PEM files to use";
> +      };
> +
> +      ocspStaplingDir = mkOption {

Okay. Will update later.
