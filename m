From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micawber: init at 0.3.5
Date: Wed, 14 Feb 2018 19:57:27 +0000
Message-ID: <34948.rc168292623@nixpkgs.nixlore.dev>
In-Reply-To: <34948.rc168182551@nixpkgs.nixlore.dev>
References: <34948@nixpkgs.nixlore.dev> <34948.rc168182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34948#discussion_r168292623
X-GitHub-Login: FRidh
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

From the guidelines:

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
