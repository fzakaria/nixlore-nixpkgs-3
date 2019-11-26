From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: init at 0.5.1
Date: Tue, 26 Nov 2019 04:10:31 +0000
Message-ID: <73988.rc350535982@nixpkgs.nixlore.dev>
In-Reply-To: <73988.patch.b8853c364199@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev> <73988.patch.b8853c364199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988#discussion_r350535982
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "arviz";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arviz-devs";
> +    repo = "arviz";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = version;
```
