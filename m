From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: 2018-04-16 -> unstable-2019-10-09
Date: Sun, 19 Jan 2020 14:17:23 +0000
Message-ID: <77966.rc368297470@nixpkgs.nixlore.dev>
In-Reply-To: <77966.patch.b7be10eead56@nixpkgs.nixlore.dev>
References: <77966@nixpkgs.nixlore.dev> <77966.patch.b7be10eead56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77966#discussion_r368297470
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -9,13 +9,13 @@ let
>                else "linux";
>  in stdenv.mkDerivation rec {
>    pname = "distrho-ports";
> -  version = "2018-04-16";
> +  version = "2019-10-09";

```suggestion
  version = "unstable-2019-10-09";
```
