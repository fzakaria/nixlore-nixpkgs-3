From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.unittestCheckHook: add some structural flag support
Date: Fri, 10 Jul 2026 13:16:35 +0000
Message-ID: <525430.rc3559185621@nixpkgs.nixlore.dev>
In-Reply-To: <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r3559185621
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260710131635.L8rhDGcmcq37AVnMOMXRH--tmqUHfouwpBe_HATYI9s@z>

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1553,21 +1565,57 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
> [...]
> +
> +`enabledTests` (`null` or list of strings)
> +
> +: White-listed test name patterns (sub-strings or globs)
> +  Each specified pattern is passed via the `-k` flag.
> +  The default value of the Nix attribute is `null`, which opts out the white-listing.
> +
> +`disabledTests` (lits of strings)

```suggestion
`disabledTests` (list of strings)
```
