From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add latexrun package
Date: Wed, 03 Apr 2019 16:11:51 +0000
Message-ID: <58939.rc271820756@nixpkgs.nixlore.dev>
In-Reply-To: <58939.patch.8cc7b1cce35e@nixpkgs.nixlore.dev>
References: <58939@nixpkgs.nixlore.dev> <58939.patch.8cc7b1cce35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58939#discussion_r271820756
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/latexrun/default.nix b/pkgs/tools/typesetting/tex/latexrun/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "latexrun";
> +    rev = "38ff6ec2815654513c91f64bdf2a5760c85da26e";
> +    sha256 = "0xdl94kn0dbp6r7jk82cwxybglm9wp5qwrjqjxmvadrqix11a48w";
> +  };
> +
> +  buildInputs = [ python3 ];
> +
> +  buildPhase = "";

```suggestion
  dontBuild = true;
```
