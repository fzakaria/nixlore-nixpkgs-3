From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce closure gnome-shell closure
Date: Thu, 16 Jan 2020 17:26:50 +0000
Message-ID: <77835.rc367551559@nixpkgs.nixlore.dev>
In-Reply-To: <77835.patch.5bec4f2022f4@nixpkgs.nixlore.dev>
References: <77835@nixpkgs.nixlore.dev> <77835.patch.5bec4f2022f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77835#discussion_r367551559
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter-gst/default.nix b/pkgs/development/libraries/clutter-gst/default.nix
> @@ -6,6 +6,8 @@ let
>  in stdenv.mkDerivation rec {
>    name = "${pname}-${version}";

can we do away with the `let in` while we're here?
