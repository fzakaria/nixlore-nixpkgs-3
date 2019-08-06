From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmloscopy: 0.1.2 -> 0.1.3
Date: Tue, 06 Aug 2019 02:01:04 +0000
Message-ID: <66146.rc310855700@nixpkgs.nixlore.dev>
In-Reply-To: <66146.patch.4ec201e7b73d@nixpkgs.nixlore.dev>
References: <66146@nixpkgs.nixlore.dev> <66146.patch.4ec201e7b73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66146#discussion_r310855700
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/xmloscopy/default.nix b/pkgs/tools/text/xml/xmloscopy/default.nix
> @@ -48,5 +48,6 @@ stdenv.mkDerivation rec {
>      homepage = https://github.com/grahamc/xmloscopy;
>      license = stdenv.lib.licenses.mit;
>      platforms = stdenv.lib.platforms.all;
> +    maintainers = [ stdenv.lib.maintainers.grahamc ];

can we `with stdenv.lib;`? it's kinda pretty that way.
