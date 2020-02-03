From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Mon, 03 Feb 2020 19:54:18 +0000
Message-ID: <78897.rc374307499@nixpkgs.nixlore.dev>
In-Reply-To: <78897@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r374307499
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
> @@ -4,6 +4,7 @@ stdenv.mkDerivation rec {
>    pname = "scs";
>    version = "2.1.1";
>  
> +  # NOTE: check pythonPackages.python-scs when updating.

this is likely uneeded, most reviewers will do `nix-review` which will pick up that this derivation has changed.

at the very least it should go in a different commit
