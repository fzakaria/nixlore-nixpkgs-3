From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 10:53:59 +0000
Message-ID: <53422.rc245474273@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245440462@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245440462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245474273
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andrix";
> +    repo = "python-snappy";
> +    rev = version;
> +    sha256 = "0hr7vslrrpxgcgsl5i5zlxay2w3075ah2rqvhrcy9y2pxll14r3n";
> +  };
> +
> +  propagatedBuildInputs = [ snappy pythonPackages.cffi cffi ];

(or do you prefer to use "with pythonPackages;" at the top?)
