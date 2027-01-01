From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ha-mcp: 9.1.0 -> 10.0.0
Date: Fri, 01 Jan 2027 08:20:02 +0000
Message-ID: <608916.rc5115551180@nixpkgs.nixlore.dev>
In-Reply-To: <608916.patch.e9899f7d54c4@nixpkgs.nixlore.dev>
References: <608916@nixpkgs.nixlore.dev> <608916.patch.e9899f7d54c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608916#discussion_r5115551180
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
> @@ -145,46 +146,39 @@ buildPythonPackage (finalAttrs: {
>    pytestFlags = [
>      "tests/src/unit/"
>    ];
> +  doCheck = false;

```suggestion
```
