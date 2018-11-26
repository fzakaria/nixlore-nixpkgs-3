From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantomatic: init at 0.7
Date: Mon, 26 Nov 2018 20:46:43 +0000
Message-ID: <51064.rc236419774@nixpkgs.nixlore.dev>
In-Reply-To: <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
References: <51064@nixpkgs.nixlore.dev> <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51064#discussion_r236419774
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/quantomatic/default.nix b/pkgs/applications/science/physics/quantomatic/default.nix
> @@ -0,0 +1,30 @@
> +{stdenv, fetchurl, jre, makeWrapper}:

```suggestion
{ stdenv, fetchurl, jre, makeWrapper}:
```
