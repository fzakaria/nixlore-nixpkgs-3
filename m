From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sndpeek: init at 1.4
Date: Sun, 29 Sep 2019 10:20:15 +0000
Message-ID: <69833.rc329347835@nixpkgs.nixlore.dev>
In-Reply-To: <69833.rc329347581@nixpkgs.nixlore.dev>
References: <69833@nixpkgs.nixlore.dev> <69833.rc329347581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69833#discussion_r329347835
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sndpeek/default.nix b/pkgs/applications/audio/sndpeek/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, libXext, libXi }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sndpeek";
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "https://soundlab.cs.princeton.edu/software/sndpeek/files/sndpeek-1.4.tgz";

Ah, yes :) Should I force push this change, or add a commit?
