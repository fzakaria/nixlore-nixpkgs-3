From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: init at 3.5.0
Date: Tue, 07 May 2019 13:16:34 +0000
Message-ID: <61065.rc281623458@nixpkgs.nixlore.dev>
In-Reply-To: <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev> <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065#discussion_r281623458
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildPythonPackage

Now I get the following error:
```
error: anonymous function at /home/etu/code/nixpkgs/pkgs/misc/doge/default.nix:1:1 called without required argument 'buildPythonPackage', at /home/etu/code/nixpkgs/lib/customisation.nix:69:12
```
