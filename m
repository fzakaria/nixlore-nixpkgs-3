From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 12 Jul 2017 22:25:45 +0000
Message-ID: <27344.rc127088300@nixpkgs.nixlore.dev>
In-Reply-To: <27344.patch.03193f542edf@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.patch.03193f542edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r127088300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio-ais/default.nix b/pkgs/applications/misc/gnuradio-ais/default.nix
> @@ -26,11 +26,15 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  patches = [ ./fix-volk.patch ];

Can you also send this patch upstream?
