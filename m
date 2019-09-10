From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.itanium_demangler: init at 1.0
Date: Tue, 10 Sep 2019 17:32:08 +0000
Message-ID: <68425.rc322871735@nixpkgs.nixlore.dev>
In-Reply-To: <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
References: <68425@nixpkgs.nixlore.dev> <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68425#discussion_r322871735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itanium_demangler/default.nix b/pkgs/development/python-modules/itanium_demangler/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bca0fae4cb0ad582a3c7ede97d66b325d13445fdf87c28947233d8559430967c";
> +  };
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with lib; {
```
