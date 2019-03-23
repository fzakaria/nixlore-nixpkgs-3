From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/python: cleanup examples, references
Date: Sat, 23 Mar 2019 02:55:09 +0000
Message-ID: <58160.rc268379535@nixpkgs.nixlore.dev>
In-Reply-To: <58160.patch.0ccfebf9f26f@nixpkgs.nixlore.dev>
References: <58160@nixpkgs.nixlore.dev> <58160.patch.0ccfebf9f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58160#discussion_r268379535
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -585,11 +582,6 @@ The `buildPythonPackage` mainly does four things:
>    environment variable and add dependent libraries to script's `sys.path`.
>  * In the `installCheck` phase, `${python.interpreter} setup.py test` is ran.
>  
> -As in Perl, dependencies on other Python packages can be specified in the

This wasn't the best description, and the reference to perl didn't seem right here.

There's also
```
The `stdenv.mkDerivation` function accepts various parameters for describing build inputs (see "Specifying dependencies"). The following are of special
interest for Python packages
```

A bit below which is a good explanation with `buildPython*` in mind.
