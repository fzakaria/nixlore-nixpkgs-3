From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: init at 0.12.8
Date: Thu, 05 Apr 2018 10:27:14 +0000
Message-ID: <38340.rc179417637@nixpkgs.nixlore.dev>
In-Reply-To: <38340.rc179413729@nixpkgs.nixlore.dev>
References: <38340@nixpkgs.nixlore.dev> <38340.rc179413729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38340#discussion_r179417637
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -83,7 +83,7 @@ let
>    };
>  in stdenv.mkDerivation rec {
>    name = "mpv-${version}";
> -  version = "0.27.2";
> +  version = "0.28.2";

Sorry, added a local change by accident. Fixed now.
