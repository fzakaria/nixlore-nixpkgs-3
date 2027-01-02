From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tio: add LevXddd as maintainer
Date: Sat, 02 Jan 2027 14:08:59 +0000
Message-ID: <610565.rc5122727053@nixpkgs.nixlore.dev>
In-Reply-To: <610565.patch.9d82a8619d6e@nixpkgs.nixlore.dev>
References: <610565@nixpkgs.nixlore.dev> <610565.patch.9d82a8619d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610565#discussion_r5122727053
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Serial console TTY";
>      homepage = "https://tio.github.io/";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.LevXddd ];

```suggestion
    maintainers =with lib.maintainers; [ LevXddd ];
```
