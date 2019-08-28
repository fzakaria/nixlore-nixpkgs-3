From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Wed, 28 Aug 2019 11:56:39 +0000
Message-ID: <67516.rc318538457@nixpkgs.nixlore.dev>
In-Reply-To: <67516.rc317931163@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.rc317931163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r318538457
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/go-shadowsocks2/default.nix b/pkgs/tools/networking/go-shadowsocks2/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "go-shadowsocks2-${version}";

Thanks
