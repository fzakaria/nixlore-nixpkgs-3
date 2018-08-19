From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Sun, 19 Aug 2018 17:34:16 +0000
Message-ID: <45336.rc211109635@nixpkgs.nixlore.dev>
In-Reply-To: <45336.patch.09bdc30afb90@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev> <45336.patch.09bdc30afb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#discussion_r211109635
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2442,6 +2442,11 @@ in {
>      doCheck = (!isPyPy);  # https://github.com/fabric/fabric/issues/11891
>      propagatedBuildInputs = with self; [ paramiko pycrypto ];
>      buildInputs = with self; [ fudge_9 nose ];
> +    meta = {
> +      description = "Pythonic remote execution";
> +      homepage    = https://www.fabfile.org/;
> +      license     = licenses.bsd;

Typo here I think, looks like it should be 2-clause BSD.
