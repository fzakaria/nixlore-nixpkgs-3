From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Sun, 22 Dec 2019 20:10:29 +0000
Message-ID: <66234.rc360726072@nixpkgs.nixlore.dev>
In-Reply-To: <66234.patch.703adfe5436c@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev> <66234.patch.703adfe5436c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#discussion_r360726072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -1,31 +1,32 @@
> -{ stdenv, buildPythonPackage, fetchPypi
> -, mock, unittest2, nose
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
> +# , mock, unittest2, nose

```suggestion
, mock, unittest2, nose
```
