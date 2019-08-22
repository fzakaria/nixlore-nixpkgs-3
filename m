From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.2 -> 2.5.3
Date: Thu, 22 Aug 2019 22:49:41 +0000
Message-ID: <67306.rc316915654@nixpkgs.nixlore.dev>
In-Reply-To: <67306.patch.8d62a398a846@nixpkgs.nixlore.dev>
References: <67306@nixpkgs.nixlore.dev> <67306.patch.8d62a398a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67306#discussion_r316915654
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -5,15 +5,19 @@
>  
>  stdenv.mkDerivation rec {

Qt apps should use `mkDerivation` (it's qt5's) and you don't need to add `wrapQtAppsHook` since it does this automatically.
