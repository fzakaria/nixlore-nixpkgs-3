From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: init at unstable-29-12-2018
Date: Tue, 26 Nov 2019 09:05:35 +0000
Message-ID: <74204.rc350611756@nixpkgs.nixlore.dev>
In-Reply-To: <74204.rc350503494@nixpkgs.nixlore.dev>
References: <74204@nixpkgs.nixlore.dev> <74204.rc350503494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74204#discussion_r350611756
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noise-repellent/default.nix b/pkgs/applications/audio/noise-repellent/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, meson, ninja, pkgconfig, fftwFloat, lv2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "noise-repellent";
> +  version = "unstable-29-12-2018";

Thanks for the feedback.  Done.
