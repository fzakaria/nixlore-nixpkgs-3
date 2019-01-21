From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 16:24:05 +0000
Message-ID: <54425.rc249512135@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249490025@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249490025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249512135
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    homepage = "https://public.readthedocs.io/en/latest/";
> +    description = "@public for populating __all__";
> +    longDescription = ''
> +      This is a very simple decorator and function which populates a module's
> +      __all__ and optionally the module globals.
> +
> +      This provides both a pure-Python implementation and a C implementation.  It is
> +      proposed that the C implementation be added to builtins_ for Python 3.6.

It looks like it might've been rejected? https://bugs.python.org/issue26632
