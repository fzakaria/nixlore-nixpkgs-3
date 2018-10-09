From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: init at 2.6
Date: Tue, 09 Oct 2018 16:33:55 +0000
Message-ID: <47978.rc223775129@nixpkgs.nixlore.dev>
In-Reply-To: <47978.rc223608019@nixpkgs.nixlore.dev>
References: <47978@nixpkgs.nixlore.dev> <47978.rc223608019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47978#discussion_r223775129
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisheetmusic/default.nix b/pkgs/applications/audio/midisheetmusic/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, fetchurl
> +, mono, dotnetPackages, makeWrapper
> +, gtk2, cups, timidity }:
> +
> +let
> +  version = "2.6";
> +in stdenv.mkDerivation {
> +  name = "midisheetmusic";

@joachifm Thanks! https://github.com/NixOS/nixpkgs/pull/48109
