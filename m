From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastdtw: init at 0.3.4
Date: Thu, 30 Jan 2020 18:41:30 +0000
Message-ID: <78868.rc373124162@nixpkgs.nixlore.dev>
In-Reply-To: <78868.patch.de02a7f128a7@nixpkgs.nixlore.dev>
References: <78868@nixpkgs.nixlore.dev> <78868.patch.de02a7f128a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78868#discussion_r373124162
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  # Pypi's tarball doesn't contain tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "fastdtw.fastdtw" ];
> +
> +  meta = with lib; {
> +    description = "Python implementation of FastDTW (Dynamic Time Warping).";

```suggestion
    description = "Python implementation of FastDTW (Dynamic Time Warping)";
```
