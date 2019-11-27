From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: v243.3 -> v243.4
Date: Wed, 27 Nov 2019 23:57:21 +0000
Message-ID: <74207.rc351540934@nixpkgs.nixlore.dev>
In-Reply-To: <74207.rc350451843@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev> <74207.rc350451843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207#discussion_r351540934
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -36,10 +36,10 @@ in stdenv.mkDerivation {
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
> -    owner = "NixOS";
> +    owner = "flokli";

Yes, I know. Still, I want to push it properly.
