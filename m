From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Fri, 01 Nov 2019 23:46:45 +0000
Message-ID: <72020.rc341784894@nixpkgs.nixlore.dev>
In-Reply-To: <72020@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r341784894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ps_mem/default.nix b/pkgs/tools/system/ps_mem/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, pythonPackages, fetchFromGitHub }:
>  
>  let
> -  version = "3.12";
> +  version = "3.13";
>    pname = "ps_mem";
>  in pythonPackages.buildPythonApplication {
>    name = "${pname}-${version}";

```suggestion
```
