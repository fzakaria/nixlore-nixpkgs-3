From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Wed, 28 Nov 2018 01:34:57 +0000
Message-ID: <48494.rc236912399@nixpkgs.nixlore.dev>
In-Reply-To: <48494.rc236839774@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.rc236839774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236912399
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -15,7 +15,7 @@
>    # gemdir is the location of the Gemfile{,.lock} and gemset.nix; usually ./.
>  , gemdir
>    # Exes is the list of executables provided by the gems in the Gemfile
> -, exes ? []
> +, exes ? [ pname ]

No problem, I thought it was a safe default, but it's hardly necessary.
