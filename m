From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 13:39:20 +0000
Message-ID: <85690.rc412990937@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412949134@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412949134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412990937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +}:
>  
> -stdenv.mkDerivation {
> -  pname = "obs-v4l2sink-unstable";
> -  version = "20181012";
> +stdenv.mkDerivation rec {
> +  pname = "obs-v4l2sink";
> +  version = "0.1.0";

Right, with this diff https://github.com/CatxFish/obs-v4l2sink/compare/0.1.0...master, I would prefer the tag as well. Though the downgrade should be mentioned in the commit message.
