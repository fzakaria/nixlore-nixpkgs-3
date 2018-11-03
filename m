From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: init at 2.0.1
Date: Sat, 03 Nov 2018 16:48:26 +0000
Message-ID: <49272.rc230560780@nixpkgs.nixlore.dev>
In-Reply-To: <49272.patch.841f3d031bae@nixpkgs.nixlore.dev>
References: <49272@nixpkgs.nixlore.dev> <49272.patch.841f3d031bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49272#discussion_r230560780
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    jre_headless
> +    tcl
> +    tk
> +  ];
> +
> +  meta = {
> +    description = "An open source implementation of Oz 3.";
> +    maintainer = lib.maintainers.layus;

```suggestion
    maintainers = lib.maintainers.layus;
```
