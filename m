From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.13.0 -> 0.14.0
Date: Fri, 16 Sep 2016 10:23:05 +0000
Message-ID: <18656.rc79142926@nixpkgs.nixlore.dev>
In-Reply-To: <18656.patch.d78e68b1a45d@nixpkgs.nixlore.dev>
References: <18656@nixpkgs.nixlore.dev> <18656.patch.d78e68b1a45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18656#discussion_r79142926
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -93,6 +88,4 @@ stdenv.mkDerivation {
>  
>      runHook postInstall
>    '';
> -
> -  inherit (unwrapped) meta;

Why did you remove this?
