From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Tue, 13 Aug 2019 02:47:41 +0000
Message-ID: <66391.rc313202097@nixpkgs.nixlore.dev>
In-Reply-To: <66391.patch.cecfde44e6f6@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev> <66391.patch.cecfde44e6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#discussion_r313202097
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-yasg/default.nix b/pkgs/development/python-modules/drf-yasg/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0ri5h5xsacm99c6gvb4ldwisbqgiv2vq8qbn7vrh6vplzlpyvzb8";
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +    inflection
> +    ruamel_yaml
> +    setuptools_scm

this should belong in nativeBuildInputs
```suggestion
    setuptools_scm
```
