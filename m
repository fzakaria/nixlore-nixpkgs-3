From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 2.1.3 -> 2.1.4
Date: Mon, 13 Nov 2017 09:09:59 +0000
Message-ID: <31588.rc150478863@nixpkgs.nixlore.dev>
In-Reply-To: <31588.rc150458961@nixpkgs.nixlore.dev>
References: <31588@nixpkgs.nixlore.dev> <31588.rc150458961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31588#discussion_r150478863
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "godot-${version}";
> -  version = "2.1.3-stable";
> +  version = "2.1.4-stable";

fixed in 8b0f2b22a52ec704def97a894c6b2c408d763be5
