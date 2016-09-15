From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Thu, 15 Sep 2016 00:36:21 +0000
Message-ID: <18575.rc78870894@nixpkgs.nixlore.dev>
In-Reply-To: <18575.patch.d6e4be7a7b61@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.patch.d6e4be7a7b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r78870894
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
> @@ -0,0 +1,37 @@
> +{stdenv, buildOcaml, fetchurl}:

Use `lib` instead of `stdenv`
