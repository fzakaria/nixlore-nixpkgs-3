From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: 2.1.1 -> 2.2.0
Date: Tue, 23 Jul 2019 08:57:55 +0000
Message-ID: <65293.rc306204770@nixpkgs.nixlore.dev>
In-Reply-To: <65293.rc306203062@nixpkgs.nixlore.dev>
References: <65293@nixpkgs.nixlore.dev> <65293.rc306203062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65293#discussion_r306204770
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -1,26 +1,20 @@
> [...]
>    avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    name = "barrier-${version}";
> -  version = "2.1.1";
> +  version = "2.2.0";

Not sure if this is true anymore
> I'll mark this as pre-release first, and people who feel confident enough can test it. The main thing that worries me is the new macOS release, there hasn't been one in a while. As I get feedback and feel confident enough, I'll eventually mark this as just a release.

GitHub seems to be calling it the latest.
