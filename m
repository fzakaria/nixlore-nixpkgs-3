From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Sat, 26 Jan 2019 14:00:56 +0000
Message-ID: <52944.rc251200109@nixpkgs.nixlore.dev>
In-Reply-To: <52944.r196788834@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev> <52944.r196788834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#discussion_r251200109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cfn_flip/default.nix b/pkgs/development/tools/cfn_flip/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "cfn_flip";

```suggestion
  pname = "cfn-flip";
```
You will need to specify `pname = "dfn_flip"` inside `fetchPypi`.
