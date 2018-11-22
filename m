From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Thu, 22 Nov 2018 08:20:37 +0000
Message-ID: <49267.rc235633547@nixpkgs.nixlore.dev>
In-Reply-To: <49267.patch.b7c28485f1e5@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev> <49267.patch.b7c28485f1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#discussion_r235633547
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgcenter/default.nix b/pkgs/tools/misc/pgcenter/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.5.0";
> +
> +  goPackagePath = "github.com/lesovsky/pgcenter";
> +
> +  src = fetchFromGitHub {
> +    owner  = "lesovsky";
> +    repo   = "pgcenter";
> +    rev    = "refs/tags/v${version}";

```suggestion
    rev    = "v${version}";
```
