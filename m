From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:17:19 +0000
Message-ID: <56303.rc259628279@nixpkgs.nixlore.dev>
In-Reply-To: <56303.patch.7242b9e02c57@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.patch.7242b9e02c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259628279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0902wzzz73ikkdy0jfhg1lx97y1gk7v1nr3d3jqqdfzaa7bmhqwj";
> +  };
> +
> +  propagatedBuildInputs = [
> +     param

```suggestion
    param
```
