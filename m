From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 19:15:07 +0000
Message-ID: <54996.rc253315124@nixpkgs.nixlore.dev>
In-Reply-To: <54996.rc253310415@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.rc253310415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253315124
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
> @@ -0,0 +1,146 @@
> [...]
> +        type = with types; nullOr lines;
> +        default = null;
> +        description = "Path to a YAML configuration file. If this option is specified then all other bazel-remote options are ignored";
> +      };
> +
> +      dir = mkOption {
> +        type = types.path;
> +        description = "Directory path where to store the cache contents";

Alright that's fine then.
