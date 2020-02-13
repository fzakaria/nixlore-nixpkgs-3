From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Thu, 13 Feb 2020 18:45:28 +0000
Message-ID: <80037.rc379049394@nixpkgs.nixlore.dev>
In-Reply-To: <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379049394
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, composer }:

I am not sure about this. Is composer actually deterministic these days? Last time I tried the order of items in the lock file changed based on composer version.
