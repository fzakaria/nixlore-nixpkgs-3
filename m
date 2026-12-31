From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dvdnavtex: init at 0.4.0
Date: Thu, 31 Dec 2026 22:13:23 +0000
Message-ID: <609935.rc5113128012@nixpkgs.nixlore.dev>
In-Reply-To: <609935.patch.8ebe283e19f3@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev> <609935.patch.8ebe283e19f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935#discussion_r5113128012
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231221323.uV3kEqyajFOa1wj9zxhHTZJfsIWJvk41NKZ1RB-QYE8@z>

> diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Extract DVD-Video titles as VOB files and count navigation packets";
> +    homepage = "https://github.com/CraigWatt/dvdnavtex";
> +    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.CraigWatt ];

```suggestion
    maintainers = with lib.maintainers; [ CraigWatt ];
```
