From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorgram: init at 1.2.0
Date: Thu, 19 Dec 2019 01:26:35 +0000
Message-ID: <75896.rc359648982@nixpkgs.nixlore.dev>
In-Reply-To: <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
References: <75896@nixpkgs.nixlore.dev> <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75896#discussion_r359648982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorgram/default.nix b/pkgs/development/python-modules/colorgram/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colorgram.py";
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname;

```suggestion
    inherit pname version;
```
