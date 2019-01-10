From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flexget 2.17.20: add transmissionrpc as dependency
Date: Thu, 10 Jan 2019 09:59:35 +0000
Message-ID: <53735.rc246697379@nixpkgs.nixlore.dev>
In-Reply-To: <53735.patch.fdfe5c28d679@nixpkgs.nixlore.dev>
References: <53735@nixpkgs.nixlore.dev> <53735.patch.fdfe5c28d679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53735#discussion_r246697379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -54,7 +54,7 @@ buildPythonApplication rec {
>      flask_login flask-cors
>      pyparsing zxcvbn-python future
>      # Optional requirements
> -    deluge-client
> +    deluge-client transmissionrpc

```suggestion
    deluge-client
    # Plugins
    transmissionrpc
```
