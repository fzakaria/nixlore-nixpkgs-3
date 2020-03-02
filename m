From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rss-bridge: init at 2020-02-26
Date: Mon, 02 Mar 2020 07:35:22 +0000
Message-ID: <81467.rc386232747@nixpkgs.nixlore.dev>
In-Reply-To: <81467.patch.ca64913facca@nixpkgs.nixlore.dev>
References: <81467@nixpkgs.nixlore.dev> <81467.patch.ca64913facca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81467#discussion_r386232747
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, fetchFromGitHub, stdenv, ... }:

```suggestion
{ config, lib, pkgs, fetchFromGitHub, stdenv, ... }:

```
