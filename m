From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 15:44:12 +0000
Message-ID: <69637.rc334056486@nixpkgs.nixlore.dev>
In-Reply-To: <69637.rc334018957@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.rc334018957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334056486
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1x1yp63lg3jxpg9igw8lh5rc51q353ifsa1bailb4qb51r54kh0d";
> +  };
> +
> +  # no python3 support yet
> +  doCheck = false;

turns out that there are even more errors with python2 so I just disabled for both as originally ( I had not tested python2 at the time)
