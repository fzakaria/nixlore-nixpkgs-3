From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax: init at 0.4.0
Date: Tue, 08 Jan 2019 17:16:22 +0000
Message-ID: <53660.rc246080235@nixpkgs.nixlore.dev>
In-Reply-To: <53660.patch.9d01ef98d008@nixpkgs.nixlore.dev>
References: <53660@nixpkgs.nixlore.dev> <53660.patch.9d01ef98d008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53660#discussion_r246080235
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pax/default.nix b/pkgs/development/tools/pax/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchFromGitHub, fetchurl, rustPlatform, runCommand } :
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "pax-${version}";

```suggestion
  name = "pax-rs-${version}";
```
