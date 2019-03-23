From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto8: init at 8.202.08.2
Date: Sat, 23 Mar 2019 06:04:57 +0000
Message-ID: <55156.rc268383732@nixpkgs.nixlore.dev>
In-Reply-To: <55156.rc268383711@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev> <55156.rc268383711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156#discussion_r268383732
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/corretto.nix b/pkgs/development/compilers/openjdk/corretto.nix
> @@ -0,0 +1,88 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, fetchpatch
> +, bash
> +, openjdk8
> +
> +, ...

Yep, also fair - done! :+1:
