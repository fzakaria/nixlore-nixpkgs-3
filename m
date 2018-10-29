From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:49:17 +0000
Message-ID: <49158.rc228910306@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.39edfe5a2dbf@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.39edfe5a2dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228910306
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/doh-proxy/default.nix b/pkgs/servers/dns/doh-proxy/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, aioh2, dnspython, aiohttp-remotes, pytestrunner, flake8
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```
