From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 00:47:27 +0000
Message-ID: <83896.rc401295241@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401295241
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -0,0 +1,72 @@
> [...]
> +### Using PHP
> +
> +#### Overview
> +
> +Several versions of PHP is available on Nix, as well as a bunch of extensions
> +and libraries available for each version of PHP.
> +
> +The attribute `php` refers to the latest version of PHP that has undergone

The attribute `php` refers to the version of PHP which is considered the most stable and thoroughly tested in nixpkgs for any given release of NixOS. Note that while this version of PHP may not be the latest major release from upstream any version of PHP supported in nixpkgs may be utilized by specifying the desired attribute by version, such as `php74`.
