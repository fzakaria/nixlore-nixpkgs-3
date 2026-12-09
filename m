From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yanone-kaffeesatz: build from source, use installFonts
Date: Wed, 09 Dec 2026 00:16:42 +0000
Message-ID: <531833.rc4849737615@nixpkgs.nixlore.dev>
In-Reply-To: <531833.patch.22ee8f3f7c1c@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.patch.22ee8f3f7c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4849737615
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209001642.eMStd4fo8ux5F6t2YUnqRCxDXoybW_OTQjCg6RHakOk@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
>  {
>    lib,
>    stdenvNoCC,
> -  fetchzip,
> +  fetchFromGitHub,
> +  yq-go,
> +  python3Packages,

```suggestion
  fetchFromGitHub,
  python3Packages,
```
