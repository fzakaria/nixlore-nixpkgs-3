From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msbuild: init at 15.8
Date: Wed, 21 Nov 2018 21:30:27 +0000
Message-ID: <50842.rc235544178@nixpkgs.nixlore.dev>
In-Reply-To: <50842@nixpkgs.nixlore.dev>
References: <50842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50842#discussion_r235544178
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
> @@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
>    # [1] https://github.com/mono/mono/blob/master/scripts/gmcs.in
>    + ''
>      ln -s $out/bin/mcs $out/bin/gmcs
> +  ''

From the previous pr:

> Update on this: I cannot recall, but I believe (knowing me probably not) the upstream Mono maintainers told me to apply this. I completely forgot about this until yesterday, though, you might have to check.

I think we'd need a definitive answer on whether this is needed to merge this.
