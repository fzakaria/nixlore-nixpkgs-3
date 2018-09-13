From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaview: init at 4.7
Date: Thu, 13 Sep 2018 10:03:40 +0000
Message-ID: <46595.rc217328731@nixpkgs.nixlore.dev>
In-Reply-To: <46595.rc217324088@nixpkgs.nixlore.dev>
References: <46595@nixpkgs.nixlore.dev> <46595.rc217324088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46595#discussion_r217328731
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seaview/default.nix b/pkgs/applications/science/biology/seaview/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  patchPhase = "sed -i 's#PATH=/bin:/usr/bin#/usr/bin/env#' seaview.cxx";
> +  installPhase = "mkdir -p $out/bin; cp seaview $out/bin";
> +
> +  meta = with stdenv.lib; {
> +    description = "GUI for molecular phylogeny";
> +    longDescription = ''
> +SeaView is a multiplatform, graphical user interface for multiple sequence alignment and molecular phylogeny.

Not at all. Will indent in the next iteration.
