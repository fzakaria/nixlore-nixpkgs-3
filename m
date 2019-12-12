From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdbtools: init at 0.1.14
Date: Thu, 12 Dec 2019 22:08:50 +0000
Message-ID: <68631.rc357396335@nixpkgs.nixlore.dev>
In-Reply-To: <68631.patch.df0ff77a23be@nixpkgs.nixlore.dev>
References: <68631@nixpkgs.nixlore.dev> <68631.patch.df0ff77a23be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68631#discussion_r357396335
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rdbtools/default.nix b/pkgs/development/tools/rdbtools/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, python3Packages }:

please use the interpreter, instead of the package set when importing python
```suggestion
{ stdenv, python }:
```
