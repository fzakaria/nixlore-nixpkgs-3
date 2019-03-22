From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Fri, 22 Mar 2019 15:19:24 +0000
Message-ID: <56867.rc268215495@nixpkgs.nixlore.dev>
In-Reply-To: <56867.rc268042235@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev> <56867.rc268042235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#discussion_r268215495
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazelisk/default.nix b/pkgs/development/tools/bazelisk/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Thanks, that does look nice! I don't feel too bad not knowing about `buildGoModule`, since it wasn't even [PR'd](https://github.com/NixOS/nixpkgs/pull/57080) until three days after I submitted this one :-) Exciting to see the stream of improvements always moving things forward. I'll re-work this.
