From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 14:48:36 +0000
Message-ID: <75106.rc355125448@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355100785@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355100785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355125448
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1p8p3lhhiyk1xl9gpgq4vbchyz57v3w7hhvsj1r90zs3cckindl8";
> +  };
> +
> +  # Tests disabled because requires downloading additional files from s3
> +  # as well as having tensorflow and/or pytorch installed to perform them.
> +  doCheck = false;

I also had a few more questions about general nix development patterns, like how to best keep your system on one release and have another repo for development, but be able to use these derivations straight after commiting? 

And a few others... is there a recommended place to ask them or we can talk somewhere? Thank you!
