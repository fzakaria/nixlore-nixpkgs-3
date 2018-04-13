From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Fri, 13 Apr 2018 20:49:01 +0000
Message-ID: <38795.rc181506583@nixpkgs.nixlore.dev>
In-Reply-To: <38795.rc181151221@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev> <38795.rc181151221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#discussion_r181506583
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cliquer/default.nix b/pkgs/development/libraries/science/math/cliquer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.21";
> +  name = "cliquer-${version}";
> +
> +  # autotoolized version of the original cliquer

Its still the same package with the same functionality, just an improved / updated build. I think thats an implementation detail that would only confuse users that want to install cliquer.

However if you prefer a name change and have a different name in mind, I'm not strongly opposed.
