From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 29 May 2020 02:50:51 +0000
Message-ID: <87828.rc432228214@nixpkgs.nixlore.dev>
In-Reply-To: <87828.patch.02e72108cf49@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.patch.02e72108cf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r432228214
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rethinkdb/default.nix b/pkgs/development/python-modules/rethinkdb/default.nix
> @@ -1,23 +1,26 @@
>  { stdenv
>  , buildPythonPackage
>  , fetchPypi
> +, python2

```suggestion
, six
```
