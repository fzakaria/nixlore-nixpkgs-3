From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lit: 0.6.0 -> 0.7.0
Date: Thu, 29 Nov 2018 17:25:54 +0000
Message-ID: <51231.rc237583832@nixpkgs.nixlore.dev>
In-Reply-To: <51231.patch.b42eab83dc29@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev> <51231.patch.b42eab83dc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231#discussion_r237583832
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
> @@ -1,12 +1,12 @@
> -{ lib, python2 }:
> +{ lib, python }:

I think we preferred to use explicit python2 or python3 cc @FRidh
