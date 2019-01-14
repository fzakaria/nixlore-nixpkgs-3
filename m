From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Mon, 14 Jan 2019 22:49:36 +0000
Message-ID: <52647.rc247689911@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc244294947@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc244294947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r247689911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarg/default.nix b/pkgs/development/python-modules/yarg/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "yarg";
> +  version = "0.1.9";
> +
> +  src = fetchFromGitHub  {
> +    owner = "kura";
> +    repo = pname;
> +    rev = "${version}";

This should still be changed.
