From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sat, 15 Jun 2019 23:40:34 +0000
Message-ID: <63179.rc294062610@nixpkgs.nixlore.dev>
In-Reply-To: <63179.patch.28070039aea7@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev> <63179.patch.28070039aea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#discussion_r294062610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
> @@ -5,21 +5,24 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gnome-mpv-${version}";

```suggestion
  pname = "gnome-mpv";
```
