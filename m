From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-jsmath: init at 1.0.1
Date: Mon, 21 Oct 2019 23:22:32 +0000
Message-ID: <71597.rc337282250@nixpkgs.nixlore.dev>
In-Reply-To: <71597.patch.5e6c62312003@nixpkgs.nixlore.dev>
References: <71597@nixpkgs.nixlore.dev> <71597.patch.5e6c62312003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71597#discussion_r337282250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix b/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, sphinx

```suggestion
```
