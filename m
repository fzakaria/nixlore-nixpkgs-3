From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda-pkg: init at 0.1.50
Date: Wed, 27 May 2020 05:39:58 +0000
Message-ID: <88015.rc430868196@nixpkgs.nixlore.dev>
In-Reply-To: <88015.patch.db1bed388503@nixpkgs.nixlore.dev>
References: <88015@nixpkgs.nixlore.dev> <88015.patch.db1bed388503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88015#discussion_r430868196
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/agda-pkg/default.nix b/pkgs/development/tools/agda-pkg/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, python3Packages, agda }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  pname = "agda-pkg";
> +  version = "0.1.49";

newer version in available
```suggestion
  version = "0.1.50";
```
