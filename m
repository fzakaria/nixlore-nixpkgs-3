From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py_stringmatching: init at 0.4.0
Date: Sun, 25 Feb 2018 09:26:02 +0000
Message-ID: <35471.rc170446977@nixpkgs.nixlore.dev>
In-Reply-To: <35471.patch.0eb46505c3b9@nixpkgs.nixlore.dev>
References: <35471@nixpkgs.nixlore.dev> <35471.patch.0eb46505c3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35471#discussion_r170446977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  checkInputs = [ nose ];
> +   
> +  propagatedBuildInputs = [ numpy six ];
> +
> +  meta = with lib; {
> +    description = "A Python string matching library including string tokenizers and string similarity measures.";

No period. See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
