From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 24 Mar 2026 21:39:54 +0000
Message-ID: <447604.rc2984432560@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2984432560
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260324213954.PICBcPPg31qOfz8ctfWmoeyXgwAR2oGbHYwCmt684Og@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      git
> +      nodejs
> +      python3
> +      pkg-config
> +      pnpm
> +      pnpmConfigHook

```suggestion
      gitMinimal
      nodejs
      pkg-config
      pnpm
      pnpmConfigHook
      python3Minimal
```
