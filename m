From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbed-cli: init at 1.8.3
Date: Mon, 14 Jan 2019 16:00:36 +0000
Message-ID: <53954.rc247549419@nixpkgs.nixlore.dev>
In-Reply-To: <53954.patch.a2fb8985efb7@nixpkgs.nixlore.dev>
References: <53954@nixpkgs.nixlore.dev> <53954.patch.a2fb8985efb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53954#discussion_r247549419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mbed-cli/default.nix b/pkgs/development/tools/mbed-cli/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, pythonPackages }:

```suggestion
{ lib, python3Packages }:
```
