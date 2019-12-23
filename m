From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Mon, 23 Dec 2019 13:50:03 +0000
Message-ID: <66234.rc360892235@nixpkgs.nixlore.dev>
In-Reply-To: <66234.rc360726072@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev> <66234.rc360726072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#discussion_r360892235
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -1,31 +1,32 @@
> -{ stdenv, buildPythonPackage, fetchPypi
> -, mock, unittest2, nose
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
> +# , mock, unittest2, nose

I have squashed and just removed the commented out test deps.
