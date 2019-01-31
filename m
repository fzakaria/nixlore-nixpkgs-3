From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Thu, 31 Jan 2019 04:46:28 +0000
Message-ID: <54972.rc252533858@nixpkgs.nixlore.dev>
In-Reply-To: <54972.rc252528931@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.rc252528931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r252533858
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "minio";
> +  version = "4.0.11";
> +
> +  disabled = isPyPy;
> +
> +  src = fetchPypi {

the tests run and passed without it?
