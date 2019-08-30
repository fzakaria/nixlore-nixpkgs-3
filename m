From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-pam: unstable-2019-03-19 -> unstable-2019-07-01
Date: Fri, 30 Aug 2019 08:59:44 +0000
Message-ID: <67747.rc319421018@nixpkgs.nixlore.dev>
In-Reply-To: <67747.patch.74bfecb7ee35@nixpkgs.nixlore.dev>
References: <67747@nixpkgs.nixlore.dev> <67747.patch.74bfecb7ee35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67747#discussion_r319421018
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yubico-pam/default.nix b/pkgs/development/libraries/yubico-pam/default.nix
> @@ -4,12 +4,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "yubico-pam";
> -  version = "unstable-2019-03-19";
> +  version = "unstable-2019-06-01";

```suggestion
  version = "unstable-2019-07-01";
```
