From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 18:08:21 +0000
Message-ID: <28796.rc136407958@nixpkgs.nixlore.dev>
In-Reply-To: <28796.patch.3866caf98dd7@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.patch.3866caf98dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136407958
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

You can add yourself as maintainer too, if you want.
