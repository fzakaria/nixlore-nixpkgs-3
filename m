From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Sat, 22 Dec 2018 09:59:21 +0000
Message-ID: <52654.rc243732366@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.684f926f6dee@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.684f926f6dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r243732366
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozsvc/default.nix b/pkgs/development/python-modules/mozsvc/default.nix
> @@ -9,19 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mozsvc";
> -  version = "0.8";
> +  version = "0.10";
>  
>    src = fetchgit {

```suggestion
   src = fetchFromGitHub {
```
