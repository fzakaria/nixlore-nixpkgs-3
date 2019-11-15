From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 17:52:14 +0000
Message-ID: <73461.rc346940228@nixpkgs.nixlore.dev>
In-Reply-To: <73461.rc346907584@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.rc346907584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346940228
X-GitHub-Login: SRGOM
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

Thank you, I wasn't aware of the changes of rfc 45.
