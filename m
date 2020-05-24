From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.lazy_import: init at 0.2.2
Date: Sun, 24 May 2020 16:40:26 +0000
Message-ID: <70921.rc429654089@nixpkgs.nixlore.dev>
In-Reply-To: <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev> <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921#discussion_r429654089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, buildPythonPackage, fetchPypi,

```suggestion
{ stdenv, buildPythonPackage, fetchPypi
```
