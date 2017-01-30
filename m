From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.pytest: defaults to pytest_30
Date: Mon, 30 Jan 2017 09:00:36 +0000
Message-ID: <22280.rc98398180@nixpkgs.nixlore.dev>
In-Reply-To: <22280.rc98385764@nixpkgs.nixlore.dev>
References: <22280@nixpkgs.nixlore.dev> <22280.rc98385764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22280#discussion_r98398180
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mir-qualia/default.nix b/pkgs/tools/text/mir-qualia/default.nix
> @@ -3,7 +3,7 @@
>  pythonPackages.buildPythonApplication rec {
>    name = "mir.qualia-${version}";
>    version = "1.0.0";
> -  doCheck = false; # 1.0.0-released pytests are broken
> +  doCheck = false; # 1.0.0-released pytests_29 are broken

Yes, thanks for spotting it! It is fixed and pushed again.
