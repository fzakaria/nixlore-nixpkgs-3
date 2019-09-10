From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 10 Sep 2019 00:46:20 +0000
Message-ID: <67897.rc322511403@nixpkgs.nixlore.dev>
In-Reply-To: <67897.rc320166902@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.rc320166902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r322511403
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchhg, obs-studio, wayland }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wlrobs";
> +  version = "82e2b93c6f662dfd9d69f7826c0096bef585c3ae";
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/wlrobs";
> +    rev = "${version}";

In order to comply with the unstable package version naming scheme, I changed the underlying code, and this code no longer exists.
