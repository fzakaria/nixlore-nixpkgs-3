From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Wed, 08 Feb 2017 13:28:35 +0000
Message-ID: <22297.rc100064451@nixpkgs.nixlore.dev>
In-Reply-To: <22297.patch.6fc34fd48a01@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.patch.6fc34fd48a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r100064451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +   name = "${pname}-${version}";
> +   pname = "treq";
> +   version = "16.12.0";
> +
> +   src = fetchurl {
> +     url = "mirror://pypi/t/${pname}/${name}.tar.gz";
> +     sha256 = "1aci3f3rmb5mdf4s6s4k4kghmnyy784cxgi3pz99m5jp274fs25h";
> +   };

tests aren't run
