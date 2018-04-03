From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:13:44 +0000
Message-ID: <37784.rc178744329@nixpkgs.nixlore.dev>
In-Reply-To: <37784.patch.d59fafd896b8@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev> <37784.patch.d59fafd896b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#discussion_r178744329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langcodes/default.nix b/pkgs/development/python-modules/langcodes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ marisa-trie ];
> +
> +  disabled = pythonOlder "3.3";
> +
> +  meta = with lib; {
> +    description = "langcodes is a toolkit for working with and comparing the standardized codes for languages, such as ‘en’ for English, ‘es’ for Spanish, and ‘zh-Hant’ for Traditional Chinese.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
