From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.16.0 -> 1.18.0
Date: Fri, 26 Apr 2019 11:23:39 +0000
Message-ID: <60060.rc278908028@nixpkgs.nixlore.dev>
In-Reply-To: <60060.patch.47bf62c0c998@nixpkgs.nixlore.dev>
References: <60060@nixpkgs.nixlore.dev> <60060.patch.47bf62c0c998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60060#discussion_r278908028
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -84,6 +87,8 @@ in stdenv.mkDerivation rec {
>  
>    doCheck = false; # requires /sys, the net
>  
> +  enableParallelBuilding = true;

No need for this now that we use meson.

```suggestion
```
