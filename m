From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.unittestCheckHook: add some structural flag support
Date: Tue, 27 Oct 2026 10:06:40 +0000
Message-ID: <525430.rc4387376501@nixpkgs.nixlore.dev>
In-Reply-To: <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r4387376501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027100640.FMYM4ciBmQp5pnZw98mWrLPlLwpJ4UF7F-lgnsc2dbc@z>

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1617,7 +1617,7 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
>  
>  #### Using unittestCheckHook {#using-unittestcheckhook}
>  
> -`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run `python -m unittest discover`:
> +`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run either `python -m unittest discover` or `python -m unittent`:

unittent
