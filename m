From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 20:04:45 +0000
Message-ID: <46534.rc217516059@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc217515674@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc217515674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r217516059
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/elf-header/default.nix b/pkgs/development/libraries/elf-header/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = null;
> +
> +  unpackPhase = "true";
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

I pulled out in https://github.com/NixOS/nixpkgs/pull/46574, let's review there? (ditto)
