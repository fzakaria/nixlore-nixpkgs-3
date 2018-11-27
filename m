From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 17:59:47 +0000
Message-ID: <44086.rc236779898@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc236715850@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc236715850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236779898
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +      pytestcov
> +      python-dotenv
> +      python-gnupg
> +      pytz
> +      termcolor
> +    ] ++ (optional stdenv.isLinux inotify_simple));
> +
> +    buildCommand = let

Done, see commit `use phases instead of buildCommand`
