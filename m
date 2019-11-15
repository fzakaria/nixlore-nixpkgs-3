From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 17:03:16 +0000
Message-ID: <73461.rc346921878@nixpkgs.nixlore.dev>
In-Reply-To: <73461.rc346908947@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.rc346908947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346921878
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +	stdenv.mkDerivation {
> +		pname = "fop";
> +		version = "1.0-rc2";
> +
> +		src = fetchFromGitHub {
> +			owner = "stefanhepp";
> +			repo = "pplatex";
> +			rev = "25bf7e121178f1fee2452b4fa9961248a045a387";

But actually, why not use the latest commit?
```suggestion
			rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
```
