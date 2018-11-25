From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 09:54:50 +0000
Message-ID: <50951.rc236066892@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.443b5e856db2@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.443b5e856db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236066892
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snuggs/default.nix b/pkgs/development/python-modules/snuggs/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "snuggs";
> +  version = "1.4.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1wg18xjmszifh3198dx3y3l31kjiaz9snsag529ih6iyr0pihmld";
> +  };
> +

This test wasn't being ran https://github.com/mapbox/snuggs/blob/master/test_snuggs.py
