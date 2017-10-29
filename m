From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:09:45 +0000
Message-ID: <30906.rc147572387@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572387
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -563,7 +563,7 @@ The following is an example:
>      propagatedBuildInputs = [ self.ZopeInterface ];
>  
>      meta = {
> -      homepage = http://twistedmatrix.com/;
> +      homepage = https://twistedmatrix.com/;
>        description = "Twisted, an event-driven networking engine written in Python";
>        license = stdenv.lib.licenses.mit;
>      };

This file looks good.
