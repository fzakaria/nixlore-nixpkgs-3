From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.12.2.1 -> 0.13
Date: Fri, 06 Mar 2020 02:20:02 +0000
Message-ID: <81847.rc388681065@nixpkgs.nixlore.dev>
In-Reply-To: <81847.patch.66aea3292fe0@nixpkgs.nixlore.dev>
References: <81847@nixpkgs.nixlore.dev> <81847.patch.66aea3292fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81847#discussion_r388681065
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A fast and lightweight fully featured OCI runtime and C library for running containers";
> -    license = licenses.gpl3;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
