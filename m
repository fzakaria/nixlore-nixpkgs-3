From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 17:12:05 +0000
Message-ID: <21075.rc91860153@nixpkgs.nixlore.dev>
In-Reply-To: <21075.patch.0783a7d262a9@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.patch.0783a7d262a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91860153
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, kubernetes }:
> +let
> +  arch = if stdenv.isLinux

Build from source is not possible?
