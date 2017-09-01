From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Fri, 01 Sep 2017 06:04:24 +0000
Message-ID: <28796.rc136504458@nixpkgs.nixlore.dev>
In-Reply-To: <28796.rc136407958@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.rc136407958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136504458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmime/3.0.nix b/pkgs/development/libraries/gmime/3.0.nix
> @@ -0,0 +1,30 @@
> [...]
> +  configureFlags = [ "--enable-introspection=yes" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = https://github.com/jstedfast/gmime/;
> +    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
> +    maintainers = [ stdenv.lib.maintainers.chaoflow ];

I have not seen anything from chaoflow, since I am maintainer. You can actually only add yourself as maintainer.
