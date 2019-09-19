From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.picos: init at 1.2.0
Date: Thu, 19 Sep 2019 14:38:41 +0000
Message-ID: <64529.rc326211898@nixpkgs.nixlore.dev>
In-Reply-To: <64529.patch.522f0c9cb590@nixpkgs.nixlore.dev>
References: <64529@nixpkgs.nixlore.dev> <64529.patch.522f0c9cb590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64529#discussion_r326211898
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    python ${src}/test.py
> +  '';
> +  
> +  meta = with lib; {
> +    description = "User friendly Python API to several conic and integer programming solvers, very much like YALMIP or CVX under MATLAB";

```suggestion
    description = "A Python interface to conic optimization solvers";
```

shorter description on gitlab
