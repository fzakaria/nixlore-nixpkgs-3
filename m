From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.6.2 -> 0.6.3.2
Date: Sun, 05 Aug 2018 19:58:55 +0000
Message-ID: <44510.rc207746869@nixpkgs.nixlore.dev>
In-Reply-To: <44510.patch.26e939e22cba@nixpkgs.nixlore.dev>
References: <44510@nixpkgs.nixlore.dev> <44510.patch.26e939e22cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44510#discussion_r207746869
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
> @@ -3,13 +3,13 @@
>  pythonPackages.buildPythonApplication rec {
>    name = "pybitmessage-${version}";

Replace this line by `pname = "pybitmessage";`.
