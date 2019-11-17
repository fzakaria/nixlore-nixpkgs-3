From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sun, 17 Nov 2019 11:38:50 +0000
Message-ID: <73496.rc347131450@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347131450
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/doc/conf.py b/nixos/lib/test-driver/nixos_test_driver/doc/conf.py
> @@ -0,0 +1,178 @@
> [...]
> +
> +# Grouping the document tree into LaTeX files. List of tuples
> +# (source start file, target name, title,
> +#  author, documentclass [howto, manual, or own class]).
> +latex_documents = [
> +    (master_doc, 'NixOStestdriver.tex', 'NixOS test driver Documentation',
> +     'Nixpkgs contributors', 'manual'),
> +]

did you run `black` over this file? If not, please do.
