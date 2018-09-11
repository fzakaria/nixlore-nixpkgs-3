From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 22:47:29 +0000
Message-ID: <46534.rc216848209@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216768270@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216768270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216848209
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9513,6 +9513,12 @@ with pkgs;
>      installLocales = config.glibc.locales or false;
>    };
>  
> +  # Provided by libc on Operating Systems that use the Extensible Linker Format.
> +  elf-header =

Hmm... I guess it's okay then. It's just semantically kind of ugly to me.
