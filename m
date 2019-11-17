From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.47 -> 2.60
Date: Sun, 17 Nov 2019 22:08:59 +0000
Message-ID: <73474.rc347162832@nixpkgs.nixlore.dev>
In-Reply-To: <73474.patch.098a903ce214@nixpkgs.nixlore.dev>
References: <73474@nixpkgs.nixlore.dev> <73474.patch.098a903ce214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73474#discussion_r347162832
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -1,74 +1,74 @@
> [...]
> +  version = "2.60";
> +  pname = "asymptote";
>  
> -  src = fetchurl {
> -    inherit (s) url sha256;
> +  src = fetchFromGitHub {
> +    owner = "vectorgraphics";
> +    repo = "asymptote";

```suggestion
    repo = pname;
```
