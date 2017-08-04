From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update homepage attributes: http -> https
Date: Fri, 04 Aug 2017 20:37:59 +0000
Message-ID: <27881.rc131481587@nixpkgs.nixlore.dev>
In-Reply-To: <27881.rc131041686@nixpkgs.nixlore.dev>
References: <27881@nixpkgs.nixlore.dev> <27881.rc131041686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27881#discussion_r131481587
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumgizmo/default.nix b/pkgs/applications/audio/drumgizmo/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
>    name = "drumgizmo-${version}";
>  
>    src = fetchurl {
> -    url = "http://www.drumgizmo.org/releases/${name}/${name}.tar.gz";
> +    url = "https://www.drumgizmo.org/releases/${name}/${name}.tar.gz";

Anyway, that's still strictly out of scope for this pr so I agree with leaving it out.
