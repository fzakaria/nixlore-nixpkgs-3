From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 16:31:32 +0000
Message-ID: <73461.rc346907584@nixpkgs.nixlore.dev>
In-Reply-To: <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346907584
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +		
> +
> +		meta = {
> +			description = "TeX/LaTeX family error parser";
> +			longDescription = ''
> +				A program that displays errors from TeX/LaTeX family programs in a user friendly format. Runs with any tex edition.
> +			'';
> +			homepage = https://github.com/stefanhepp/pplatex;

```suggestion
			homepage = "https://github.com/stefanhepp/pplatex";
```
see https://github.com/NixOS/rfcs/pull/45
