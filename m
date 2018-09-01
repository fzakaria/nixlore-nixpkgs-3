From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:11:17 +0000
Message-ID: <45890.rc214510990@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.4f09e0584906@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.4f09e0584906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510990
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/1.6.nix b/pkgs/development/python-modules/astroid/1.6.nix
> @@ -0,0 +1,6 @@
> +{ callPackage }:

If 1.6 is a legacy version we need for Python 2, then we copy in the whole expression, as we don't know how much the new one will deviate from the old one.
