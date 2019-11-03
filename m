From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mpld3: init at 0.3
Date: Sun, 03 Nov 2019 17:53:43 +0000
Message-ID: <70457.rc341863929@nixpkgs.nixlore.dev>
In-Reply-To: <70457.rc341863655@nixpkgs.nixlore.dev>
References: <70457@nixpkgs.nixlore.dev> <70457.rc341863655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70457#discussion_r341863929
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpld3/default.nix b/pkgs/development/python-modules/mpld3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib jinja2 ];
> +  # Tests disabled as they need a working X display
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "D3 Viewer for Matplotlib";

This was a reference from some other location. Now fixed to not be vertically aligned.
