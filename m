From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cde: init at 0.1
Date: Thu, 23 Mar 2017 23:09:01 +0000
Message-ID: <24225.rc107805031@nixpkgs.nixlore.dev>
In-Reply-To: <24225.rc107561265@nixpkgs.nixlore.dev>
References: <24225@nixpkgs.nixlore.dev> <24225.rc107561265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24225#discussion_r107805031
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cde/default.nix b/pkgs/tools/package-management/cde/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation {
> +  name = "cde-0.1";
> +  src = fetchgit {
> +    url = "https://github.com/pgbovine/CDE.git";

Thanks for fixing - was planning on doing it tomorrow evening but you beat me to it :smile:.
