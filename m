From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-filter-repo: init at 2.24.0
Date: Fri, 10 Jan 2020 17:57:26 +0000
Message-ID: <77418.rc365357369@nixpkgs.nixlore.dev>
In-Reply-To: <77418.patch.bc6c029e129a@nixpkgs.nixlore.dev>
References: <77418@nixpkgs.nixlore.dev> <77418.patch.bc6c029e129a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77418#discussion_r365357369
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix b/pkgs/applications/version-management/git-and-tools/git-filter-repo/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchPypi, buildPythonApplication }:

```suggestion
{ stdenv, fetchPypi, buildPythonApplication, setuptools_scm }:
```
