From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.30.0 -> 1.30.1
Date: Wed, 14 Nov 2018 19:38:22 +0000
Message-ID: <50006.rc233591163@nixpkgs.nixlore.dev>
In-Reply-To: <50006.rc232848442@nixpkgs.nixlore.dev>
References: <50006@nixpkgs.nixlore.dev> <50006.rc232848442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50006#discussion_r233591163
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
> @@ -3,16 +3,16 @@
>  let
>    # Note: the version MUST be one version prior to the version we're
>    # building
> -  version = "1.29.2";
> +  version = "1.30.0";

I don't know either, but I think we've been doing minor releases.
