From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sat, 07 Mar 2020 11:51:41 +0000
Message-ID: <78483.rc389249448@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029877@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389249448
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "moyix";
> +    repo = "creddump";
> +    rev = "ed95e1a9a920e04733a2950f7de0ff5bdfec631c";
> +    sha256 = "1sy8r72x4c0qasg1p5wnxhfvymji2gvjx13k9qizag20fy80lcyi";
> +  };
> +
> +  dontBuild = true;

:+1: Then perhaps:

```suggestion
  # No setup.py is available
  dontBuild = true;
```
