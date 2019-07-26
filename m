From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Fri, 26 Jul 2019 22:33:37 +0000
Message-ID: <65429.rc307929331@nixpkgs.nixlore.dev>
In-Reply-To: <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev> <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#discussion_r307929331
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -m0644 -- *.ini "$_themesdir"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Syntax-highlighting for Zshell";
> +    homepage = https://github.com/zdharma/fast-syntax-highlighting ;
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ qyliss ];

```suggestion
```

I would not be a good maintainer of this software, considering I’ve never heard of it!
