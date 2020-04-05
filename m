From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drm_info: 2.1.0 -> 2.2.0
Date: Sun, 05 Apr 2020 19:25:21 +0000
Message-ID: <84341.rc403745886@nixpkgs.nixlore.dev>
In-Reply-To: <84341.patch.8f991fe01254@nixpkgs.nixlore.dev>
References: <84341@nixpkgs.nixlore.dev> <84341.patch.8f991fe01254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84341#discussion_r403745886
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drm_info/default.nix b/pkgs/development/tools/drm_info/default.nix
> @@ -1,25 +1,25 @@
> [...]
>  
>    nativeBuildInputs = [ meson ninja pkgconfig ];
> -  buildInputs = [ libdrm json_c ];
> +  buildInputs = [ libdrm json_c pciutils ];
>  
>    meta = with stdenv.lib; {
>      description = "Small utility to dump info about DRM devices.";
> -    homepage = "https://github.com/ascent12/drm_info";

it is good to have the link there to be able to copy it, for example when you review a pr
