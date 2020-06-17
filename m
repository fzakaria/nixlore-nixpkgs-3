From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 17 Jun 2020 16:10:43 +0000
Message-ID: <61253.rc441662854@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.12c781be3ea5@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.12c781be3ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r441662854
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intel-openmp/default.nix b/pkgs/development/python-modules/intel-openmp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://software.intel.com/en-us/articles/empowering-science-with-high-performance-python";
> +    description = "Intel OpenMP Runtime Library";
> +    platforms = [ "x86_64-linux" ];
> +    license = lib.licenses.issl;
> +    maintainer = with lib.maintainers; [ tbenst ];

To fix eval:
```suggestion
    maintainers = with lib.maintainers; [ tbenst ];
```
