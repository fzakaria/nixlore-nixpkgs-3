From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Sun, 25 Nov 2018 11:01:16 +0000
Message-ID: <49267.rc236068899@nixpkgs.nixlore.dev>
In-Reply-To: <49267.rc235633547@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev> <49267.rc235633547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#discussion_r236068899
X-GitHub-Login: marsam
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

fixed, sorry for the delay
