From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 08:11:03 +0000
Message-ID: <59368.rc275109307@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275103352@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275103352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275109307
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +      bootstrap-nodes = bootstrapNodes;
> +    }
> +  );
> +in {
> +  options.services.tox-node = {
> +    enable = mkEnableOption "Tox Node service";
> +
> +    logType = mkOption {

RFC 42 is not merged yet so I prefer not to hurry.
