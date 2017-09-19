From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Tue, 19 Sep 2017 19:03:06 +0000
Message-ID: <29229.rc139786511@nixpkgs.nixlore.dev>
In-Reply-To: <29229.patch.d5dbc14bf513@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev> <29229.patch.d5dbc14bf513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#discussion_r139786511
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -47,21 +46,21 @@ buildPythonPackage rec {
> [...]
>            };
> -          py35 = {
> -            url = tfurl "linux" "cpu" "cp35-cp35m-linux_x86_64";
> -            sha256 = "0ahz9222rzqrk43lb9w4m351klkm6mlnnvw8xfqip28vbmymw90b";
> +          py3 = {
> +            url = tfurl "linux" "cpu" "cp36-cp36m-linux_x86_64";
> +            sha256 = "1qm8lm2f6bf9d462ybgwrz0dn9i6cnisgwdvyq9ssmy2f1gp8hxk";
>            };

@jyp The problem is for example here, notice `py3` and `py36` are both in your result. Git still managed to merge it without conflicts ;)
