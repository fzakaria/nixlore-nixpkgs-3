From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi: init at 2019-10-28
Date: Wed, 30 Oct 2019 21:15:34 +0000
Message-ID: <72298.rc340861834@nixpkgs.nixlore.dev>
In-Reply-To: <72298.patch.9b66a895c232@nixpkgs.nixlore.dev>
References: <72298@nixpkgs.nixlore.dev> <72298.patch.9b66a895c232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72298#discussion_r340861834
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi/default.nix b/pkgs/applications/misc/wofi/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchhg, pkgconfig, wayland, gtk3 }:

```suggestion
{ stdenv, lib, fetchhg, pkg-config, wayland, gtk3 }:
```
