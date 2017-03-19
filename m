From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sun, 19 Mar 2017 21:22:19 +0000
Message-ID: <24002.rc106819079@nixpkgs.nixlore.dev>
In-Reply-To: <24002.rc106792926@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev> <24002.rc106792926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#discussion_r106819079
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +let
> +  ver = "2016-05-13";
> +in
> +stdenv.mkDerivation {
> +  name = "vogl-${ver}";
> +  version = "${ver}";
> +
> +  src = fetchgit {

Done.
