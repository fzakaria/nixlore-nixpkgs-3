From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sat, 21 Mar 2020 00:55:48 +0000
Message-ID: <81079.rc395944996@nixpkgs.nixlore.dev>
In-Reply-To: <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r395944996
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, gnome3, pkgs, substituteAll, translate-shell}:

```suggestion
{ stdenv, fetchFromGitHub, gnome3, pkgs, substituteAll, translate-shell }:
```
