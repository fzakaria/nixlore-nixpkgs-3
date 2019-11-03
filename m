From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:29:09 +0000
Message-ID: <72714.rc341857379@nixpkgs.nixlore.dev>
In-Reply-To: <72714.rc341856084@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.rc341856084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341857379
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
> +    sha256 = "0jb6yya9yx4z52p5m32dqj0kgc6aaz9df8mvq0hzy40bqb3czwvq";
> +  };
> +  config = ./zmalllinugz.config;
> +
> +in
> +stdenv.mkDerivation rec {
> +  name = "zmalllinugz";

ok, fixed, new commit coming
