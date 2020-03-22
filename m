From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16.1 -> 1.16.2
Date: Sun, 22 Mar 2020 13:40:31 +0000
Message-ID: <83122.rc396094918@nixpkgs.nixlore.dev>
In-Reply-To: <83122.patch.591abbda9726@nixpkgs.nixlore.dev>
References: <83122@nixpkgs.nixlore.dev> <83122.patch.591abbda9726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83122#discussion_r396094918
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.16.x.nix b/pkgs/development/tools/misc/automake/automake-1.16.x.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      branch = "1.15";

This should be 1.16.
