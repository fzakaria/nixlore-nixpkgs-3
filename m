From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Sat, 26 May 2018 14:29:46 +0000
Message-ID: <40611.rc191050345@nixpkgs.nixlore.dev>
In-Reply-To: <40611.patch.4b5e23deff87@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev> <40611.patch.4b5e23deff87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#discussion_r191050345
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/urn/default.nix b/pkgs/development/compilers/urn/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchFromGitLab, buildEnv, makeWrapper, lua, luajit, readline
> +, useLuaJit ? false
> +, extraLibraries ? []
> +}:
> +
> +let
> +  urnVersion = "0.7.1";

I'd just call this `version`
