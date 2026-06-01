From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Mon, 01 Jun 2026 18:02:07 +0000
Message-ID: <525430.rc3336173770@nixpkgs.nixlore.dev>
In-Reply-To: <525430.patch.c2cce2cd57fd@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.patch.c2cce2cd57fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r3336173770
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260601180207.TwNYaor0UFpOuQ8B_9Ojkb3rvWbf5YROVPZldzjVI2o@z>

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1590,6 +1590,14 @@ For better overridability, `unittestCheckHook` supports the following variables:
>    Each specified pattern is passed via the `-k` flag.
>    The default value of the Nix attribute is `null`, which opts out the white-listing.
>  
> +`disabledTests` (lits of strings)
> +
> +: Black-listed test name patterns.
> +  It constructs a `-k` pattern that matches anything but the patterns listed on `disabletTests`.

disabletTests -> disabledTests
