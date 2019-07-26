From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Fri, 26 Jul 2019 00:54:08 +0000
Message-ID: <64321.rc307553679@nixpkgs.nixlore.dev>
In-Reply-To: <64321@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r307553679
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cnvkit/default.nix b/pkgs/applications/science/biology/cnvkit/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    future
> +    pillow
> +    cnvR
> +    pomegranate
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://cnvkit.readthedocs.io";

```suggestion
    homepage = "https://cnvkit.readthedocs.io";
```
