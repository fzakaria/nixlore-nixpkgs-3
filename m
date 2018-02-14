From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micawber: init at 0.3.5
Date: Wed, 14 Feb 2018 14:04:21 +0000
Message-ID: <34948.rc168182551@nixpkgs.nixlore.dev>
In-Reply-To: <34948.patch.8ab1db0ff5e4@nixpkgs.nixlore.dev>
References: <34948@nixpkgs.nixlore.dev> <34948.patch.8ab1db0ff5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34948#discussion_r168182551
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    homepage = http://micawber.readthedocs.io/en/latest/;
> +    description = "A small library for extracting rich content from urls";
> +    license = licenses.mit;
> +    longDescription = ''
> +      micawber supplies a few methods for retrieving rich metadata
> +      about a variety of links, such as links to youtube videos.
> +      micawber also provides functions for parsing blocks of text and html
> +      and replacing links to videos with rich embedded content.

Even though I personally dislike not capitalizing the beginning of a sentence, I see that it's just copied from readthedocs. So I guess just leave it like that :)
