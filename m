From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Thu, 17 May 2018 14:24:46 +0000
Message-ID: <40666.rc188977031@nixpkgs.nixlore.dev>
In-Reply-To: <40666.r121064565@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev> <40666.r121064565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#discussion_r188977031
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/M32edit/default.nix b/pkgs/applications/audio/M32edit/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, lib, libX11, libXext, alsaLib, freetype }:
> +# //   libStdCxx = stdenv.cc.cc.lib;

Could you clean this?
