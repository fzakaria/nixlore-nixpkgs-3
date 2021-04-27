From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:26:44 +0000
Message-ID: <87054.rc620770391@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620770391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/icons-papirus/default.nix b/pkgs/applications/misc/themix/icons-papirus/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, themix-gui, python3, papirus-icon-theme }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "themix-icons-papirus";
> +
> +  inherit (themix-gui) version src;

```suggestion
  pname = "themix-icons-papirus";
  inherit (themix-gui) version src;
```
