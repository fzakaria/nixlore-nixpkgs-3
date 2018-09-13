From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 21:40:05 +0000
Message-ID: <46534.rc217542925@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc217515674@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc217515674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r217542925
X-GitHub-Login: LnL7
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

Only the unpack phase uses it, which is disabled.
