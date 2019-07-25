From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Thu, 25 Jul 2019 19:36:04 +0000
Message-ID: <65376.rc307467074@nixpkgs.nixlore.dev>
In-Reply-To: <65376.rc307461951@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.rc307461951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r307467074
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -22,10 +22,10 @@ stdenv.mkDerivation rec {
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
> -    owner = "NixOS";
> +    owner = "abbradar";

I'm still testing, the first iteration of the patch didn't work. I'll do that right as my tests pass!
