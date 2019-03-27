From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.cherrypy: 18.1.0 -> 18.1.1
Date: Wed, 27 Mar 2019 15:46:39 +0000
Message-ID: <58443.rc269633211@nixpkgs.nixlore.dev>
In-Reply-To: <58443.rc269625610@nixpkgs.nixlore.dev>
References: <58443@nixpkgs.nixlore.dev> <58443.rc269625610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58443#discussion_r269633211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -1,54 +1,39 @@
>  { lib, buildPythonPackage, fetchPypi, isPy3k

I added `disabled = !isPy3k` just to make sure.
