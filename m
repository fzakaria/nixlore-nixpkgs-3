From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-store-gcs-proxy: init at 0.1.0
Date: Thu, 05 Sep 2019 22:03:56 +0000
Message-ID: <68139.rc321502911@nixpkgs.nixlore.dev>
In-Reply-To: <68139.patch.7286a3403e6c@nixpkgs.nixlore.dev>
References: <68139@nixpkgs.nixlore.dev> <68139.patch.7286a3403e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68139#discussion_r321502911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-store-gcs-proxy/default.nix b/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  goPackagePath = "github.com/tweag/nix-store-gcs-proxy";
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    description = "A HTTP nix store that proxies requests to Google Storage";
> +    homepage = "https://github.com/tweag/nix-store-gcs-proxy";
> +    license = lib.licenses.apl2;

```suggestion
    license = lib.licenses.asl20;
```
