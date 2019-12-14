From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sat, 14 Dec 2019 14:00:54 +0000
Message-ID: <75047.rc357919264@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355183721@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355183721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r357919264
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,151 @@
> [...]
> +            description = ''
> +              Configure the nginx reverse proxy settings.
> +            '';
> +          };
> +
> +          hostName = mkOption {
> +            type = types.str;
> +            default = "";

@kampka maybe you accidentally pushed something wrong because the `default` value and assertion still show.
