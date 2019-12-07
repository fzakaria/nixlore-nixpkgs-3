From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 14:33:15 +0000
Message-ID: <75106.rc355124799@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355100785@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355100785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355124799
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

yup, done - thank you. 

I seem to be missing a trick here, how did you quickly find the substring for which tests to exclude? For both transformers and sacremoses? Thanks!
