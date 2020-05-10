From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 06:49:52 +0000
Message-ID: <87450.rc422597587@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r422597587
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -423,10 +544,11 @@ Note also the line `doCheck = false;`, we explicitly disabled running the test-s
> [...]
> -instead of installing the package this command creates a special link to the project code.
> -That way, you can run updated code without having to reinstall after each and every change you make.
> -Development mode is also available. Let's see how you can use it.
> +As a Python developer you're likely aware of [development mode](http://setuptools.readthedocs.io/en/latest/setuptools.html#development-mode)
> +(`python setup.py develop`); instead of installing the package this command
> +creates a special link to the project code. That way, you can run updated code
> +without having to reinstall after each and every change you make. Development
> +mode is also available. Let's see how you can use it.

is also available for `setuptools`-based projects.

While we now have PEP 517/518, there is no generic approach (yet).
