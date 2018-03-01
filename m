From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 08:39:21 +0000
Message-ID: <36108.rc171490917@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171490917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async/default.nix b/pkgs/development/python-modules/async/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchPypi, nose
> +, zlib }:
> +
> +# The only user of this is "appdaemon" and we should drop it when appdaemon moves away from it:
> +# https://github.com/home-assistant/appdaemon/issues/246

I'm wondering why ofborg labeled 11-100 rebuilds, then. However, I cannot find any other users of async as well
