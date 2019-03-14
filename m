From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron cash update
Date: Thu, 14 Mar 2019 10:23:06 +0000
Message-ID: <57594.rc265501880@nixpkgs.nixlore.dev>
In-Reply-To: <57594.patch.32c205789e55@nixpkgs.nixlore.dev>
References: <57594@nixpkgs.nixlore.dev> <57594.patch.32c205789e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57594#discussion_r265501880
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
> @@ -7,14 +7,14 @@ let
>  in
>  
>  python3Packages.buildPythonApplication rec {
> -  version = "3.3.2";
> +  version = "3.3.6";
>    name = "electron-cash-${version}";

```suggestion
  pname = "electron-cash";
```
