From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-packr: init at 1.13.7
Date: Mon, 06 Jan 2020 05:00:46 +0000
Message-ID: <60069.rc363158841@nixpkgs.nixlore.dev>
In-Reply-To: <60069.patch.456d28e6e755@nixpkgs.nixlore.dev>
References: <60069@nixpkgs.nixlore.dev> <60069.patch.456d28e6e755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60069#discussion_r363158841
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-packr/default.nix b/pkgs/development/tools/go-packr/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoPackage, fetchgit }:
> +
> +buildGoPackage rec {
> +  name = "go-packr-${version}";
> +  version = "v1.13.7";

Please update to the latest stable version currently "2.7.1".
```suggestion
  version = "2.7.1";
```
