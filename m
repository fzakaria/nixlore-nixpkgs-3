From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spavro: init at 1.1.22
Date: Mon, 17 Feb 2020 15:51:40 +0000
Message-ID: <80338.rc380257694@nixpkgs.nixlore.dev>
In-Reply-To: <80338.patch.a32e4e55bb60@nixpkgs.nixlore.dev>
References: <80338@nixpkgs.nixlore.dev> <80338.patch.a32e4e55bb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80338#discussion_r380257694
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spavro/default.nix b/pkgs/development/python-modules/spavro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "6a6c32d53e3b882964fbcbd9b4e3bfd071567be0";
> +    sha256 = "0y1gnh282j9phq0rmj9zrr19wzgdwn5n5svqlpc8icx8z3slf7g0";
> +  };
> +  
> +  propagatedBuildInputs = [ six ];
> +  
> +  # test_ipc.py:test_server_with_path depends on accessing an external server
> +  patchPhase = ''

postPatch
