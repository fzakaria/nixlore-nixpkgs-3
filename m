From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nipy ecosystem: quote homepage urls
Date: Thu, 09 Apr 2020 08:18:49 +0000
Message-ID: <84643.rc406035239@nixpkgs.nixlore.dev>
In-Reply-To: <84643.patch.92763dd8f12b@nixpkgs.nixlore.dev>
References: <84643@nixpkgs.nixlore.dev> <84643.patch.92763dd8f12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84643#discussion_r406035239
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
> @@ -106,7 +106,7 @@ buildPythonPackage rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = https://nipy.org/nipype/;
> +    homepage = "https://nipy.org/nipype/";

```suggestion
    homepage = "https://nipy.org/nipype";
```
