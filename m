From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py_stringmatching: init at 0.4.0
Date: Sat, 24 Feb 2018 16:05:40 +0000
Message-ID: <35471.rc170424919@nixpkgs.nixlore.dev>
In-Reply-To: <35471.patch.0eb46505c3b9@nixpkgs.nixlore.dev>
References: <35471@nixpkgs.nixlore.dev> <35471.patch.0eb46505c3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35471#discussion_r170424919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +   
> +  propagatedBuildInputs = [ numpy six ];
> +
> +  meta = with lib; {
> +    description = "This project seeks to build a Python software package that consists of a comprehensive and scalable set of string tokenizers (such as alphabetical tokenizers, whitespace tokenizers) and string similarity measures (such as edit distance, Jaccard, TF/IDF).";

Too long. This could be a `longDescription`. Also please split it into multiple lines.
