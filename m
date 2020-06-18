From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Thu, 18 Jun 2020 07:27:48 +0000
Message-ID: <83874.rc442022246@nixpkgs.nixlore.dev>
In-Reply-To: <83874.patch.9e7da183828c@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev> <83874.patch.9e7da183828c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#discussion_r442022246
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swiftshader/default.nix b/pkgs/development/libraries/swiftshader/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "swiftshader";
> +  version = "2020-06-17";
> +
> +  src = fetchgit {
> +    url = "https://swiftshader.googlesource.com/SwiftShader";
> +    rev = "763957e6b4fc1aa360ab19c4109b8b26686783e8";
> +    sha256 = "0mp77cp85mbs83wpwqhn3myzdfdid8jdq2mxf65cchb643amdsr3";

still seems to be a wrong hash.
