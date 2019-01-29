From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Tue, 29 Jan 2019 22:00:56 +0000
Message-ID: <54893.rc252035956@nixpkgs.nixlore.dev>
In-Reply-To: <54893.patch.ee6dd6acb4be@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.patch.ee6dd6acb4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252035956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-fstrings/default.nix b/pkgs/development/python-modules/future-fstrings/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, buildPythonPackage, fetchPypi }:

```suggestion
{ lib, buildPythonPackage, fetchPypi }:
```
for all packages
