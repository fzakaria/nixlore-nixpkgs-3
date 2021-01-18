From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortextool: init at version 0.1.4
Date: Mon, 18 Jan 2021 00:29:58 +0000
Message-ID: <87627.rc559263941@nixpkgs.nixlore.dev>
In-Reply-To: <87627.patch.b45ba12eeb49@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev> <87627.patch.b45ba12eeb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627#discussion_r559263941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cortex/cortextool.nix b/pkgs/servers/monitoring/cortex/cortextool.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0p3g418bg6agk6manibazlb2rplv8253z5gka5nb37jvccz6k38v";
> +  };
> +
> +  modSha256 = "0wpmn6clmsb5ird9h8wx6njg6xgpmw80zx4dbpmifsgirldi5yjd";
> +
> +  buildFlagsArray =''
> +    -ldflags=

```suggestion
    -ldflags=
        -s -w
```
