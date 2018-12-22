From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Sat, 22 Dec 2018 09:58:56 +0000
Message-ID: <52654.rc243732358@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r243732358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,13 +16,13 @@
>  
>  buildPythonPackage rec {
>    pname = "syncserver";
> -  version = "1.6.0";
> +  version = "1.8.0";
>    disabled = ! isPy27;
>  
>    src = fetchgit {

```suggestion
   src = fetchFromGitHub {
```
