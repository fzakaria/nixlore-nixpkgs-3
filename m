From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Fri, 10 Jul 2026 18:50:32 +0000
Message-ID: <525430.rc3561277818@nixpkgs.nixlore.dev>
In-Reply-To: <525430.rc3336173770@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.rc3336173770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r3561277818
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260710185032.I_o5ga0C42ul82D6TUIrIMUEop8BK7hWdxRsqI3fqXI@z>

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1590,6 +1590,14 @@ For better overridability, `unittestCheckHook` supports the following variables:
>    Each specified pattern is passed via the `-k` flag.
>    The default value of the Nix attribute is `null`, which opts out the white-listing.
>  
> +`disabledTests` (lits of strings)
> +
> +: Black-listed test name patterns.
> +  It constructs a `-k` pattern that matches anything but the patterns listed on `disabletTests`.

Addressed.
