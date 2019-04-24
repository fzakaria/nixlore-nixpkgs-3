From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 16:51:32 +0000
Message-ID: <60166.rc278222077@nixpkgs.nixlore.dev>
In-Reply-To: <60166.rc278189674@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev> <60166.rc278189674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#discussion_r278222077
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -133,7 +133,6 @@ stdenv.mkDerivation rec {
>      ++ (with darwin.apple_sdk.frameworks; optionals stdenv.isDarwin [ Cocoa OpenGL ])
>      ;
>  
> -  configurePlatforms = [ ];

But it's a harmless env var now!
