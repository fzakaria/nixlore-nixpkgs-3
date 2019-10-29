From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify-server: init at 2.0.10
Date: Tue, 29 Oct 2019 19:59:31 +0000
Message-ID: <70441.rc340294894@nixpkgs.nixlore.dev>
In-Reply-To: <70441.patch.3461ec2ffdd5@nixpkgs.nixlore.dev>
References: <70441@nixpkgs.nixlore.dev> <70441.patch.3461ec2ffdd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70441#discussion_r340294894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      stateDirectoryName = mkOption {
> +        type = types.str;
> +        default = "gotify-server";
> +        description = ''
> +          The name of the directory below <filename>/var/lib</filename> where
> +          gotify stores its runtime data.

Any reason this was made configurable?
