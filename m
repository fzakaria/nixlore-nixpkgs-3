From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Thu, 27 Dec 2018 15:23:25 +0000
Message-ID: <52647.rc244172586@nixpkgs.nixlore.dev>
In-Reply-To: <52647.patch.709c6c46b933@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.patch.709c6c46b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244172586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, pythonPackages }:
> +
> +pythonPackages.buildPythonPackage rec {

```suggestion
pythonPackages.buildPythonApplication rec {
```
