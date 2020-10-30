From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hledger-web service/ module
Date: Fri, 30 Oct 2020 15:59:47 +0000
Message-ID: <78096.rc515205267@nixpkgs.nixlore.dev>
In-Reply-To: <78096.rc376331881@nixpkgs.nixlore.dev>
References: <78096@nixpkgs.nixlore.dev> <78096.rc376331881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78096#discussion_r515205267
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        Port to listen on.
> +      '';
> +    };
> +
> +    capabilities = mkOption {
> +      type = types.commas;
> +      default = "view,add";

removed the add capability
