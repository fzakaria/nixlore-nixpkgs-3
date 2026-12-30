From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk
Date: Wed, 30 Dec 2026 08:05:45 +0000
Message-ID: <585287.rc5095706224@nixpkgs.nixlore.dev>
In-Reply-To: <585287.rc5092912251@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev> <585287.rc5092912251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#discussion_r5095706224
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logfire-sdk/default.nix b/pkgs/development/python-modules/logfire-sdk/default.nix
> @@ -116,79 +111,44 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "../tests/test_secret_scrubbing.py"
> +    "../tests/test_baggage.py"
>    ];
>  
>    meta = {
>      changelog = "https://logfire.pydantic.dev/docs/release-notes";
> -    description = "Uncomplicated Observability for Python and beyond";
> +    description = "The best Python observability tool! 🪵🔥";

Oh this is wrong on multiple accounts :) Thanks for pointing that out.
