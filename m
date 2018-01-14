From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Sun, 14 Jan 2018 19:44:31 +0000
Message-ID: <33853.rc161407845@nixpkgs.nixlore.dev>
In-Reply-To: <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r161407845
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildGoPackage rec {
> +  name = "teleport-${version}";
> +  version = "2.4.0";
> +  rev = "e9d66456309661c8da60e2cc66bc2a27d5739bef";
> +
> +  goPackagePath = "github.com/gravitational/teleport";
> +  buildPhase = ''
> +runHook preBuild

Indentation
