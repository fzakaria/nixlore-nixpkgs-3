From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Mon, 27 Apr 2020 10:08:43 +0000
Message-ID: <85899.rc415683518@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414522803@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414522803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r415683518
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libevdev/default.nix b/pkgs/development/python-modules/libevdev/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "10gwj08kn2rs4waq7807mq34cbavgkpg8fpir8mvnba601b8q4r4";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Python wrapper around the libevdev C library";
> +    homepage = "https://gitlab.freedesktop.org/libevdev/python-libevdev";

But this is clearly linux-specific, isn't it?
