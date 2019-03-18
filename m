From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tayga: init at 0.9.2
Date: Mon, 18 Mar 2019 17:25:06 +0000
Message-ID: <57048.rc266555213@nixpkgs.nixlore.dev>
In-Reply-To: <57048.patch.2c330e1382d5@nixpkgs.nixlore.dev>
References: <57048@nixpkgs.nixlore.dev> <57048.patch.2c330e1382d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57048#discussion_r266555213
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, autoconf, automake }:

Need to drop automake and autoconf here too
