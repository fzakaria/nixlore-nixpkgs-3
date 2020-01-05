From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Sun, 05 Jan 2020 03:47:50 +0000
Message-ID: <76962.rc363067740@nixpkgs.nixlore.dev>
In-Reply-To: <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev> <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#discussion_r363067740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colormath";
> +  version = "3.0.0";
> +
> +  src = fetchPypi {
> +    inherit version;

```suggestion
    inherit pname version;
```
