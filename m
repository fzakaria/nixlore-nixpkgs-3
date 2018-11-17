From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clightning: init module
Date: Sat, 17 Nov 2018 22:59:20 +0000
Message-ID: <50531.rc234424165@nixpkgs.nixlore.dev>
In-Reply-To: <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
References: <50531@nixpkgs.nixlore.dev> <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50531#discussion_r234424165
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clightning.nix b/nixos/modules/services/networking/clightning.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +
> +
> +        type = types.attrsOf (types.submodule {
> +          options = {
> +
> +            dataDir = mkOption {
> +              type = types.path;

forgot default here
