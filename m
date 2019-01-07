From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] void: init at 1.1.5
Date: Mon, 07 Jan 2019 20:04:53 +0000
Message-ID: <53588.rc245781136@nixpkgs.nixlore.dev>
In-Reply-To: <53588.patch.66fe6f10fc79@nixpkgs.nixlore.dev>
References: <53588@nixpkgs.nixlore.dev> <53588.patch.66fe6f10fc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53588#discussion_r245781136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/void/default.nix b/pkgs/tools/misc/void/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "spacejam";
> +    repo = "void";
> +    rev = "${version}";
> +    sha256 = "08vazw4rszqscjz988k89z28skyj3grm81bm5iwknxxagmrb20fz";
> +  };
> +
> +  # The tests are long-running and not that useful
> +  checkPhase = null;

```suggestion
  doCheck = false;
```
