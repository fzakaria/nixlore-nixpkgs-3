From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Tue, 27 Aug 2019 07:29:56 +0000
Message-ID: <67516.rc317931163@nixpkgs.nixlore.dev>
In-Reply-To: <67516.patch.e1b208fec60f@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.patch.e1b208fec60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r317931163
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/go-shadowsocks2/default.nix b/pkgs/tools/networking/go-shadowsocks2/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "go-shadowsocks2-${version}";

I believe `pname` should work with `buildGoPackage` from looking at its source
