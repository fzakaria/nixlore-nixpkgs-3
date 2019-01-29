From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 22:21:31 +0000
Message-ID: <54813.rc252042638@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.cdc3ee316fad@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.cdc3ee316fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r252042638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    click
> +    pydot
> +    ipython
> +    pyqt5
> +    pyperclip
> +  ];
> +
> +  # The package doesn't contain any tests.

```suggestion
  # Tests are not shipped on PyPI.
```
See https://github.com/androguard/androguard/tree/master/tests.
