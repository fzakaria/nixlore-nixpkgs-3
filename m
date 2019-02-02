From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Sat, 02 Feb 2019 00:49:55 +0000
Message-ID: <53717.rc253242777@nixpkgs.nixlore.dev>
In-Reply-To: <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r253242777
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, fetchFromGitHub, python27Packages, lib
> +, geoip ? null

You don't need `? null` here.
