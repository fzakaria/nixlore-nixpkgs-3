From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.1 -> 1.3.2
Date: Tue, 05 May 2020 11:03:22 +0000
Message-ID: <86857.rc420026997@nixpkgs.nixlore.dev>
In-Reply-To: <86857.patch.17125fd23500@nixpkgs.nixlore.dev>
References: <86857@nixpkgs.nixlore.dev> <86857.patch.17125fd23500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86857#discussion_r420026997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -80,12 +83,9 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace libhb/module.defs \
>        --replace /usr/include/libxml2 ${libxml2.dev}/include/libxml2

Just pointing out that I confirm this is still needed.
