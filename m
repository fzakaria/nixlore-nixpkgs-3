From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 17 Feb 2021 14:08:37 +0000
Message-ID: <75866.rc577639058@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r577639058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -0,0 +1,28 @@
> +{stdenv, lib, fetchFromGitHub, libX11}:

```suggestion
{stdenv, lib, fetchFromGitHub, libX11 }:
```
