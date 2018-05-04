From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yowsup: 2.5.2 -> 2.5.7
Date: Fri, 04 May 2018 06:18:36 +0000
Message-ID: <39926.rc185997261@nixpkgs.nixlore.dev>
In-Reply-To: <39926.patch.cf50edf58385@nixpkgs.nixlore.dev>
References: <39926@nixpkgs.nixlore.dev> <39926.patch.cf50edf58385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39926#discussion_r185997261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
> @@ -5,7 +5,7 @@
>  buildPythonPackage rec {
>    name = "${pname}-${version}";

drop this line
