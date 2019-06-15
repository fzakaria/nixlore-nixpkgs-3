From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] infix: init at 1.2
Date: Sat, 15 Jun 2019 18:09:03 +0000
Message-ID: <63010.rc294055268@nixpkgs.nixlore.dev>
In-Reply-To: <63010.patch.53e81f6f7d8c@nixpkgs.nixlore.dev>
References: <63010@nixpkgs.nixlore.dev> <63010.patch.53e81f6f7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63010#discussion_r294055268
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06136f03d5b361718b8d0d234042f7b2f203910d8568f63df2f866b547b3d4b9";
> +  };
> +
> +  doCheck = true;

not needed
