From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 05 Feb 2020 21:33:39 +0000
Message-ID: <74091.rc375520129@nixpkgs.nixlore.dev>
In-Reply-To: <74091.r354055697@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.r354055697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r375520129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/querystring_parser/default.nix b/pkgs/development/python-modules/querystring_parser/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, buildPythonPackage, fetchPypi, python, isPy27

the name of the folder should be the normalized name, so `querystring-parser`
