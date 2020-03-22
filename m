From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 22 Mar 2020 17:47:13 +0000
Message-ID: <61253.rc396121370@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r396121370
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +      --replace "'opencv-python~=3.4'," "" \
> +      --replace "ipython-genutils==0.2.0" "ipython-genutils" \
> +      --replace "'intel-openmp'," "" \
> +      --replace "ruamel.yaml~=0.15" "ruamel.yaml"
> +  '';
> +  /* checkInputs = with python3Packages; [ */
> +      /* py */
> +  /* ]; */

```suggestion

```
