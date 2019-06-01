From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfc3987: init at 1.3.8
Date: Sat, 01 Jun 2019 00:56:36 +0000
Message-ID: <62312.rc289585493@nixpkgs.nixlore.dev>
In-Reply-To: <62312.patch.9ed7c047b89a@nixpkgs.nixlore.dev>
References: <62312@nixpkgs.nixlore.dev> <62312.patch.9ed7c047b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62312#discussion_r289585493
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3987/default.nix b/pkgs/development/python-modules/rfc3987/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "d3c4d257a560d544e9826b38bc81db676890c79ab9d7ac92b39c7a253d5ca733";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://pypi.python.org/pypi/rfc3987";

```suggestion
    homepage = "https://pypi.python.org/pypi/rfc3987";
```
