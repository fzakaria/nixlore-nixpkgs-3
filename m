From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing-extensions: init at 3.6.5
Date: Thu, 24 May 2018 10:36:35 +0000
Message-ID: <40983.rc190540323@nixpkgs.nixlore.dev>
In-Reply-To: <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
References: <40983@nixpkgs.nixlore.dev> <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40983#discussion_r190540323
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, isPy3k, python, pytest, tox, typing }:
> +let

neither tox nor pytest seem used
