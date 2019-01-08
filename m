From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:58:15 +0000
Message-ID: <53599.rc245857466@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245826204@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245826204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245857466
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder

Sorry I misread the `tomlkit` `pyproject.toml` file completely. This is not actually necessary at all.
