From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.31.1 -> 2.32
Date: Tue, 12 Feb 2019 09:12:02 +0000
Message-ID: <55485.rc255861288@nixpkgs.nixlore.dev>
In-Reply-To: <55485.patch.25663893d843@nixpkgs.nixlore.dev>
References: <55485@nixpkgs.nixlore.dev> <55485.patch.25663893d843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55485#discussion_r255861288
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -9,10 +9,7 @@
>  let
>    reuseLibs = enableShared && withAllTargets;
>  
> -  # Remove gold-symbol-visibility patch when updating, the proper fix
> -  # is now upstream.
> -  # https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=commitdiff;h=330b90b5ffbbc20c5de6ae6c7f60c40fab2e7a4f;hp=99181ccac0fc7d82e7dabb05dc7466e91f1645d3
> -  version = "2.31.1";

may wish to revise commit message since this starts with 2.31.1 not 2.30.
