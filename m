From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgproxy: init at 2.8.1
Date: Sat, 07 Mar 2020 01:24:44 +0000
Message-ID: <77469.rc389212976@nixpkgs.nixlore.dev>
In-Reply-To: <77469.rc365457034@nixpkgs.nixlore.dev>
References: <77469@nixpkgs.nixlore.dev> <77469.rc365457034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77469#discussion_r389212976
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/imgproxy/default.nix b/pkgs/servers/imgproxy/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, pkg-config, vips, gobject-introspection }:
> +
> +buildGoModule rec {
> +  version = "2.8.1";

Fwiw, I've stopped complaining about tiny issues like this, since I've been told there's too much bikeshedding like that, which can be demotivating for contributors.
