From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Mon, 05 Nov 2018 09:01:12 +0000
Message-ID: <49764.rc230671676@nixpkgs.nixlore.dev>
In-Reply-To: <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev> <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#discussion_r230671676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchFromGitHub, pythonPackages, ansible }:
> +{ stdenv, fetchFromGitHub, python3Packages, ansible }:

You might want to replace `python3Packages` by `python3` ...
