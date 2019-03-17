From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ADLPlug: v1.0.0-beta.5 -> v1.0.0
Date: Sun, 17 Mar 2019 02:51:16 +0000
Message-ID: <57744.rc266222089@nixpkgs.nixlore.dev>
In-Reply-To: <57744.patch.47ea1dee0442@nixpkgs.nixlore.dev>
References: <57744@nixpkgs.nixlore.dev> <57744.patch.47ea1dee0442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57744#discussion_r266222089
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/adlplug/default.nix b/pkgs/applications/audio/adlplug/default.nix
> @@ -5,13 +5,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "${pname}-${version}";
> -  version = "v1.0.0-beta.5";
> +  version = "v1.0.0";

```suggestion
  version = "1.0.0";
```
It's not typical to include a v prefix in the version string.
