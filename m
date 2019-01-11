From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: document ways of obtaining source hashes
Date: Fri, 11 Jan 2019 05:37:56 +0000
Message-ID: <53785.rc247007749@nixpkgs.nixlore.dev>
In-Reply-To: <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
References: <53785@nixpkgs.nixlore.dev> <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53785#discussion_r247007749
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -876,6 +876,107 @@ src = fetchFromGitHub {
> [...]
> +     Prefetch by package source (with <literal>nix-prefetch-url
> +     '&lt;nixpkgs&gt;' -A <replaceable>PACKAGE</replaceable>.src</literal>,
> +     where <replaceable>PACKAGE</replaceable> is package attribute name). Hash
> +     is printed to stdout.
> +    </para>
> +    <para>
> +     This works well when you've upgraded existing package version and want to
> +     find out new hash, but is useless if package doesn't have top-level

It's not so much a question of top-level attribute, as of being accessible via an attribute path.
