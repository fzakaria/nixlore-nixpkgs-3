From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Mon, 05 Feb 2018 23:47:45 +0000
Message-ID: <34533.rc166149136@nixpkgs.nixlore.dev>
In-Reply-To: <34533.patch.a6ee80aa18a1@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev> <34533.patch.a6ee80aa18a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#discussion_r166149136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rm -f dendropy/test/test_dataio_nexml_reader_tree_list.py
> +  '';
> +
> +  checkInputs = [ pkgs.glibcLocales ];
> +
> +  meta = {
> +    homepage = http://dendropy.org/;
> +    description = "a Python library for phylogenetic computing";

Capitalize first letter please.
