From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:29:29 +0000
Message-ID: <79171.rc375544445@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375544445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtextstyle/default.nix b/pkgs/development/libraries/libtextstyle/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      it is an asset on which we may build many other steps. This package
> +      offers to programmers, translators, and even users, a well integrated
> +      set of tools and documentation. Specifically, the GNU `gettext'
> +      utilities are a set of tools that provides a framework to help other
> +      GNU packages produce multi-lingual messages.
> +    '';
> +
> +    homepage = https://www.gnu.org/software/gettext/;

```suggestion
    homepage = "https://www.gnu.org/software/gettext/";
```
