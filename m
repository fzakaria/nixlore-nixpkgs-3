From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Sun, 20 May 2018 00:09:23 +0000
Message-ID: <40666.rc189447797@nixpkgs.nixlore.dev>
In-Reply-To: <40666.rc188977031@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev> <40666.rc188977031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#discussion_r189447797
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/M32edit/default.nix b/pkgs/applications/audio/M32edit/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, lib, libX11, libXext, alsaLib, freetype }:
> +# //   libStdCxx = stdenv.cc.cc.lib;

done
