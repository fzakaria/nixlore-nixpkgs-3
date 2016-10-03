From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsbeautifier: init 1.6.4
Date: Mon, 03 Oct 2016 18:27:05 +0000
Message-ID: <19206.rc81610268@nixpkgs.nixlore.dev>
In-Reply-To: <19206.patch.3298c13d5240@nixpkgs.nixlore.dev>
References: <19206@nixpkgs.nixlore.dev> <19206.patch.3298c13d5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19206#discussion_r81610268
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7415,6 +7415,25 @@ in modules // {
> [...]
> +      url = "mirror://pypi/j/jsbeautifier/${name}.tar.gz";
> +      sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
> +    };
> +
> +    meta = {
> +      homepage    = "http://jsbeautifier.org";
> +      description = "JavaScript unobfuscator and beautifier.";
> +      license     = stdenv.lib.licenses.mit;

do you want to maintain it?
