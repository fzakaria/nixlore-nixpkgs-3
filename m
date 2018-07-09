From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Mon, 09 Jul 2018 00:04:31 +0000
Message-ID: <43227.rc200859513@nixpkgs.nixlore.dev>
In-Reply-To: <43227.patch.656740da3b10@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev> <43227.patch.656740da3b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#discussion_r200859513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, go }:

I don't think you need go here
