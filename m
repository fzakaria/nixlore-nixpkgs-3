From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Tue, 17 Dec 2019 22:47:36 +0000
Message-ID: <75840.rc359070072@nixpkgs.nixlore.dev>
In-Reply-To: <75840.patch.0353324898b8@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.patch.0353324898b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r359070072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -1,33 +1,33 @@
> [...]
>  buildPythonPackage rec {
> -  pname = "pypandoc";
> -  version = "1.4";
> -
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "e914e6d5f84a76764887e4d909b09d63308725f0cbb5293872c2c92f07c11a5b";
> +  pname = "pypandoc-unstable";

If this was pulled from master, then unstable should go into version https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-530555222
```suggestion
  pname = "pypandoc";
```
