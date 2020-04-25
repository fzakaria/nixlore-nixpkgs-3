From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Sat, 25 Apr 2020 02:44:50 +0000
Message-ID: <85899.rc414959071@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414522803@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414522803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414959071
X-GitHub-Login: jonringer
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

buildPythonPackage will set this to platforms.all by default
