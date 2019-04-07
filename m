From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shabnam-fonts: init at v4.0.0
Date: Sun, 07 Apr 2019 08:26:56 +0000
Message-ID: <58446.rc272823583@nixpkgs.nixlore.dev>
In-Reply-To: <58446.rc270676417@nixpkgs.nixlore.dev>
References: <58446@nixpkgs.nixlore.dev> <58446.rc270676417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58446#discussion_r272823583
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/shabnam-fonts/default.nix b/pkgs/data/fonts/shabnam-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "shabnam-fonts";
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rastikerdar";
> +    repo = "shabnam-font";
> +    rev = "v${version}";
> +    sha256 = "1nya9cbbs6sgv2w3zyah3lb1kqylf922q3fazh4l7bi6zgm8q680";

Done!
