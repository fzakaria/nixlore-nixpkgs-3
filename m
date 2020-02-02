From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: fixing mistake in venv example
Date: Sun, 02 Feb 2020 13:39:46 +0000
Message-ID: <78953.rc373846790@nixpkgs.nixlore.dev>
In-Reply-To: <78953.rc373802558@nixpkgs.nixlore.dev>
References: <78953@nixpkgs.nixlore.dev> <78953.rc373802558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78953#discussion_r373846790
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1061,11 +1061,11 @@ in pkgs.mkShell rec {
>      pythonPackages.numpy
>      pythonPackages.requests
>  
> -    # the following packages are related to the dependencies of your python
> +    # The following packages exemplify dependencies of your python

Someone suggested me to put it like this. What do you think?
```
In this particular example, in order to compile any binary extensions they may
require, the python modules listed in the hypothetical requirements.txt need
the following packages to be installed locally:
```
It keeps the original content but it feels tidier to me.
