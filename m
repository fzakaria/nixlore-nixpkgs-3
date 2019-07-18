From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 19:06:40 +0000
Message-ID: <65035.rc305071729@nixpkgs.nixlore.dev>
In-Reply-To: <65035.patch.b444004d63bb@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.patch.b444004d63bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305071729
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ${python.interpreter} setup.py test --modules
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://www.ctcms.nist.gov/fipy/;
> +    description = "A Finite Volume PDE Solver Using Python";
> +    license = licenses.free;
> +    maintainers = with maintainers; [ costrouc ];

@wd15 please add yourself as a maintainer as well. You will also need to edit `maintainers/maintainer-list.nix` in the PR as well.
