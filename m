From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:16:11 +0000
Message-ID: <82993.rc398141003@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.84c285676053@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.84c285676053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398141003
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/devilspie2/default.nix b/pkgs/applications/misc/devilspie2/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>        positioned at a specific screen position, or position a window
>        on a specific workspace.
>      '';
> -    homepage = http://www.gusnan.se/devilspie2/;
> +    homepage = https://www.gusnan.se/devilspie2/;

```suggestion
    homepage = "https://www.gusnan.se/devilspie2/";
```
