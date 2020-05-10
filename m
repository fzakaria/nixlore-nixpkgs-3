From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP arduino core upgrade.
Date: Sun, 10 May 2020 10:40:01 +0000
Message-ID: <87479.rc422625336@nixpkgs.nixlore.dev>
In-Reply-To: <87479.patch.f9499ce57290@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev> <87479.patch.f9499ce57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479#discussion_r422625336
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
>  
>      # Deliberately break build.xml's download statement in order to cause
>      # an error if anything needed is missing from download.nix.
> -    substituteInPlace build/build.xml --replace "get src" "get error"
> +    #substituteInPlace build/build.xml --replace "get src" "get error"

Why is this commented out?
