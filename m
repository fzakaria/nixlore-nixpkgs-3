From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thonny: 3.0.5 -> 3.1.2
Date: Fri, 01 Mar 2019 07:19:33 +0000
Message-ID: <56434.rc261499979@nixpkgs.nixlore.dev>
In-Reply-To: <56434.rc260505538@nixpkgs.nixlore.dev>
References: <56434@nixpkgs.nixlore.dev> <56434.rc260505538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56434#discussion_r261499979
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asttokens/1.6.nix b/pkgs/development/python-modules/asttokens/1.6.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchPypi, buildPythonPackage, pythonOlder, isPyPy

No, this was a commit error.
