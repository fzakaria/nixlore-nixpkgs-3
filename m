From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Wed, 14 Mar 2018 18:21:27 +0000
Message-ID: <36899.rc174562536@nixpkgs.nixlore.dev>
In-Reply-To: <36899.patch.8187d93da2b5@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev> <36899.patch.8187d93da2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#discussion_r174562536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
> @@ -7,18 +7,17 @@
>  , python
>  , isPy3k
>  }:
> +
>  buildPythonPackage rec {
> -  name = "${pname}-${version}";
>    pname = "ftfy";
> -  # latest is 5.1.1, buy spaCy requires 4.4.3

Why did you drop the comment?
Please open a PR at the spaCy side that allows it to use a newer ftfy version.
