From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sat, 14 Dec 2019 15:05:29 +0000
Message-ID: <75047.rc357922429@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355183721@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355183721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r357922429
X-GitHub-Login: kampka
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

@aanderse Yeah, something seems to have gone wrong there, should be fixed now.
Good catch, thanks :+1:
