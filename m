From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.lazy_import: init at 0.2.2
Date: Sat, 23 May 2020 08:33:14 +0000
Message-ID: <70921.rc429527312@nixpkgs.nixlore.dev>
In-Reply-To: <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev> <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921#discussion_r429527312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, isPy3k

```suggestion
{ stdenv, buildPythonPackage, fetchPypi,
```
