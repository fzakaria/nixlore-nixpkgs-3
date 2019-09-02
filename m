From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-pipedrive: init at 0.4.0
Date: Mon, 02 Sep 2019 13:47:14 +0000
Message-ID: <67946.rc319965421@nixpkgs.nixlore.dev>
In-Reply-To: <67946.patch.0a7905ce74b1@nixpkgs.nixlore.dev>
References: <67946@nixpkgs.nixlore.dev> <67946.patch.0a7905ce74b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67946#discussion_r319965421
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pipedrive/default.nix b/pkgs/development/python-modules/python-pipedrive/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, python
> +, isPy3k

`isPy3k` could be dropped.
