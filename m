From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.30.0 -> 1.30.1
Date: Mon, 12 Nov 2018 23:34:01 +0000
Message-ID: <50006.rc232848442@nixpkgs.nixlore.dev>
In-Reply-To: <50006.patch.934e48940199@nixpkgs.nixlore.dev>
References: <50006@nixpkgs.nixlore.dev> <50006.patch.934e48940199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50006#discussion_r232848442
X-GitHub-Login: Mic92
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

@grahamc  one major version? You said people from `#rust` told you that.
