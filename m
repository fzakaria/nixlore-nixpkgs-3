From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Thu, 15 Feb 2018 06:26:30 +0000
Message-ID: <34956.rc168388636@nixpkgs.nixlore.dev>
In-Reply-To: <34956.rc168213382@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev> <34956.rc168213382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#discussion_r168388636
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/caffe2/default.nix b/pkgs/development/libraries/science/math/caffe2/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    dst = "pybind11";
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "caffe2-${version}";
> +  version = "0.8.1";
> +  src = fetchurl {

Makes sense, thanks! Have updated the PR.
