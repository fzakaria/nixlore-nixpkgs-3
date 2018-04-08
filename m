From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crip: init at 3.9; perlPackages.CDDB_get: init at 2.28
Date: Sun, 08 Apr 2018 10:32:11 +0000
Message-ID: <38594.rc179943096@nixpkgs.nixlore.dev>
In-Reply-To: <38594.rc179941934@nixpkgs.nixlore.dev>
References: <38594@nixpkgs.nixlore.dev> <38594.rc179941934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38594#discussion_r179943096
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/crip/default.nix b/pkgs/applications/audio/crip/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    homepage = http://bach.dynet.com/crip/;
> +    description = "Terminal-based ripper/encoder/tagger tool for creating Ogg Vorbis/FLAC files";
> +    license = stdenv.lib.licenses.gpl1;
> +    platforms = stdenv.lib.platforms.linux;

the process is described here: https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer
