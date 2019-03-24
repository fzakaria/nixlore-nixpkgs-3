From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyhocon: init at 0.3.51
Date: Sun, 24 Mar 2019 12:30:29 +0000
Message-ID: <57025.rc268431493@nixpkgs.nixlore.dev>
In-Reply-To: <57025.rc268391012@nixpkgs.nixlore.dev>
References: <57025@nixpkgs.nixlore.dev> <57025.rc268391012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57025#discussion_r268431493
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # Tests fail because necessary data files aren't packaged for PyPi yet.
> +  # See https://github.com/chimpler/pyhocon/pull/203
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/chimpler/pyhocon/;
> +    description = "HOCON parser for Python";
> +    # Long description copied from <GitHub>/setup.py on 2019-03-06.

I'd rather keep this. Only slightly worse than no long description at all is a copy/pasted description with no reference cited. :) However, I don't like my shorthand, so I'll be more explicit.
