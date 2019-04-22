From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modd: init at 0.8
Date: Mon, 22 Apr 2019 20:32:58 +0000
Message-ID: <59898.rc277425908@nixpkgs.nixlore.dev>
In-Reply-To: <59898.rc277422516@nixpkgs.nixlore.dev>
References: <59898@nixpkgs.nixlore.dev> <59898.rc277422516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59898#discussion_r277425908
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/modd/default.nix b/pkgs/development/tools/modd/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoPackage, fetchFromGitHub, stdenv }:
> +
> +buildGoPackage rec {
> +  name = "modd-${version}";

8d19382ac3f92dbaea5fdcbc35f570b0959e5d5f
