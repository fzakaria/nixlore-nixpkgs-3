From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:14:09 +0000
Message-ID: <37784.rc178744449@nixpkgs.nixlore.dev>
In-Reply-To: <37784.patch.3d93a9b1d213@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev> <37784.patch.3d93a9b1d213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#discussion_r178744449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mecab-python3/default.nix b/pkgs/development/python-modules/mecab-python3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "mecab-python3";
> +  version = "0.7";
> +
> +
> +   src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "007dg4f5fby2yl7cc44x6xwvcrf2w2ifmn0rmk56ss33mhs8l6qy";
> +   };

indentation
