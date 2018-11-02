From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.snapcast: init at 2.0.9
Date: Fri, 02 Nov 2018 10:22:51 +0000
Message-ID: <49591.rc230327376@nixpkgs.nixlore.dev>
In-Reply-To: <49591.rc230088908@nixpkgs.nixlore.dev>
References: <49591@nixpkgs.nixlore.dev> <49591.rc230088908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49591#discussion_r230327376
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snapcast/default.nix b/pkgs/development/python-modules/snapcast/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0hlfcg0qdfavjzhxz4v2spjkj6440a1254wrncfkfkyff6rv9x3s";
> +  };
> +
> +  propagatedBuildInputs = [ construct ];
> +
> +  # I need to see why the tests are not running
> +  doCheck = false;

No tests in tarball. https://github.com/happyleavesaoc/python-snapcast/issues/23
