From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nipy ecosystem: quote homepage urls
Date: Thu, 09 Apr 2020 08:18:31 +0000
Message-ID: <84643.rc406035091@nixpkgs.nixlore.dev>
In-Reply-To: <84643.patch.8073255e471e@nixpkgs.nixlore.dev>
References: <84643@nixpkgs.nixlore.dev> <84643.patch.8073255e471e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84643#discussion_r406035091
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = https://nipy.org/nibabel/;
> +    homepage = "https://nipy.org/nibabel/";

```suggestion
    homepage = "https://nipy.org/nibabel";
```
