From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Fri, 01 Nov 2019 17:34:24 +0000
Message-ID: <72455.rc341676651@nixpkgs.nixlore.dev>
In-Reply-To: <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341676651
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trac/default.nix b/pkgs/tools/misc/trac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, psycopg2
> +, pymysql
> +, git
> +, setuptools
> +}:
> +
> +
> +buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```
