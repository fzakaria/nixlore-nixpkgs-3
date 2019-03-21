From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Thu, 21 Mar 2019 17:56:08 +0000
Message-ID: <58064.rc267886281@nixpkgs.nixlore.dev>
In-Reply-To: <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r267886281
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "la-capitaine-icon-theme";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "keeferrourke";
> +    repo = "la-capitaine-icon-theme";

```suggestion
    repo = pname;
```

makes sense to reuse it.
