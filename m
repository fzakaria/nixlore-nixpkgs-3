From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 19:47:26 +0000
Message-ID: <51244.rc237633879@nixpkgs.nixlore.dev>
In-Reply-To: <51244.patch.3f806a0ae7f0@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev> <51244.patch.3f806a0ae7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#discussion_r237633879
X-GitHub-Login: c0bw3b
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

v1.2 is from 2014 and the latest v2.1 from 2016 already. That's quite a version gap..
