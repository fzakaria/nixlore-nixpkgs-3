From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 20:39:53 +0000
Message-ID: <51244.rc237650300@nixpkgs.nixlore.dev>
In-Reply-To: <51244.rc237633879@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev> <51244.rc237633879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#discussion_r237650300
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, cmake, freeimage }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "perceptualdiff";
> +  name = "${pname}-${version}";
> +  version = "1.2";

Yes, as explained in the description I plan to update it, but this matches what is currently used on Ubuntu, even disco:  https://packages.ubuntu.com/source/disco/perceptualdiff
