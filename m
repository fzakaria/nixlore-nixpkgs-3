From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.moderngl_window: init at 1.2.0
Date: Sun, 25 Aug 2019 12:34:29 +0000
Message-ID: <67399.rc317396212@nixpkgs.nixlore.dev>
In-Reply-To: <67399.patch.83a03193c77b@nixpkgs.nixlore.dev>
References: <67399@nixpkgs.nixlore.dev> <67399.patch.83a03193c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67399#discussion_r317396212
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3674,6 +3674,8 @@ in {
>  
>    moderngl = callPackage ../development/python-modules/moderngl { };
>  
> +  moderngl_window = callPackage ../development/python-modules/moderngl_window { };

```suggestion
  moderngl-window = callPackage ../development/python-modules/moderngl_window { };
```

As per https://www.python.org/dev/peps/pep-0503/#normalized-names
