From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow YAML on other platforms as well.
Date: Thu, 17 May 2018 23:28:46 +0000
Message-ID: <40640.rc189129586@nixpkgs.nixlore.dev>
In-Reply-To: <40640.rc189024436@nixpkgs.nixlore.dev>
References: <40640@nixpkgs.nixlore.dev> <40640.rc189024436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40640#discussion_r189129586
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyaml/default.nix b/pkgs/development/libraries/libyaml/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation {
>      homepage = http://pyyaml.org/;
>      description = "A YAML 1.1 parser and emitter written in C";
>      license = licenses.mit;
> -    platforms = platforms.unix;
> +    platforms = platforms.all;

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-lib.nix#L125
