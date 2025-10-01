From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 08:05:45 +0000
Message-ID: <447604.rc2393777884@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2393777884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251001080545.IzImINwraLf6qunVZ-4bn2aWhCHcryHLJ248AmK_Evs@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    src = patchedSrc;
> +
> +    extraConfigureFlags = [
> +      "--with-app-basename=Glide"
> +    ];
> +
> +    meta = {
> +      description = "An extensible and keyboard-focused web browser built on Firefox";

```suggestion
      description = "Extensible and keyboard-focused web browser built on Firefox";
```
