From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Tue, 18 Feb 2020 00:10:01 +0000
Message-ID: <80374.rc380403194@nixpkgs.nixlore.dev>
In-Reply-To: <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r380403194
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rizsotto/scan-build";
> +    license = licenses.ncsa;
> +    description = "static code analyzer wrapper for Clang.";

```suggestion
    description = "Static code analyzer wrapper for Clang";
```
