From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 12:05:09 +0000
Message-ID: <86927.rc420057246@nixpkgs.nixlore.dev>
In-Reply-To: <86927.patch.5e337ad90bfc@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.patch.5e337ad90bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420057246
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, buildGo114Package, substituteAll, fetchgit }:

```suggestion
{ stdenv, buildGo114Package, substituteAll, fetchFromGitHub }:
```
