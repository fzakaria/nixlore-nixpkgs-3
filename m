From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add mattrobenolt
Date: Fri, 01 Jan 2027 22:53:13 +0000
Message-ID: <610283.rc5119349019@nixpkgs.nixlore.dev>
In-Reply-To: <610283.patch.9555ba8e1588@nixpkgs.nixlore.dev>
References: <610283@nixpkgs.nixlore.dev> <610283.patch.9555ba8e1588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610283#discussion_r5119349019
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101225313.iPPG4QONjiFZLfeZe2NPI7r_sWPerYCVp0TpnmVIOUE@z>

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
>      description = "CLI for Jinja2";
>      homepage = "https://github.com/mattrobenolt/jinja2-cli";
>      license = lib.licenses.bsd2;
> -    maintainers = with lib.maintainers; [ jonasfranke ];
> +    maintainers = with lib.maintainers; [ jonasfranke mattrobenolt ];

The ci will fail on this
```suggestion
    maintainers = with lib.maintainers; [
      jonasfranke
      mattrobenolt
    ];
```
