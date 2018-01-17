From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 07:08:28 +0000
Message-ID: <33886.rc161970253@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.434ddab5cfc8@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.434ddab5cfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161970253
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnet/1.1.nix b/pkgs/development/libraries/libnet/1.1.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl }:
> +
> +let
> +
> +in

Empty let binding.
