From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops-dns: init at f6c3f79
Date: Fri, 02 Feb 2018 10:12:35 +0000
Message-ID: <34510.rc165605914@nixpkgs.nixlore.dev>
In-Reply-To: <34510.patch.da6b85be5198@nixpkgs.nixlore.dev>
References: <34510@nixpkgs.nixlore.dev> <34510.patch.da6b85be5198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34510#discussion_r165605914
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixops/nixops-dns.nix b/pkgs/tools/package-management/nixops/nixops-dns.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, stdenv
> +, buildGoPackage
> +, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "nixops-dns";
> +  version = "HEAD";

I tagged it with `v1.0` https://github.com/kamilchm/nixops-dns/releases/tag/v1.0 to make it look better
