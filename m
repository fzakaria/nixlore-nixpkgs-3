From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Tue, 23 Jul 2019 07:50:36 +0000
Message-ID: <64891.rc306173436@nixpkgs.nixlore.dev>
In-Reply-To: <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306173436
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, glib, pcre, json-glib, gobject-introspection }:

```suggestion
{ stdenv, fetchFromGitHub, cmake, pkgconfig, glib, pcre, json-glib }:
```
