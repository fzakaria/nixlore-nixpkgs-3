From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Tue, 24 Nov 2020 20:45:49 +0000
Message-ID: <48091.rc529866944@nixpkgs.nixlore.dev>
In-Reply-To: <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r529866944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, patchelf }:
> +
> +stdenv.mkDerivation rec {
> +  name = "helix-cli-${version}";

```suggestion
  pname = "helix-cli";
```
