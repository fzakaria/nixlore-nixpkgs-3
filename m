From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dj-static: init at 0.0.6
Date: Sun, 04 Dec 2022 20:25:51 +0000
Message-ID: <64527.rc1039025249@nixpkgs.nixlore.dev>
In-Reply-To: <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev> <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527#discussion_r1039025249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dj-static/default.nix b/pkgs/development/python-modules/dj-static/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.0.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vz8ij123nhg5mhr8z0wzkjcq6pvlq2damp9wgk24yb16b2w2bh3";
> +  };
> +
> +  doCheck = true;

But how do we check?
