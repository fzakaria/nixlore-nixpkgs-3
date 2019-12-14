From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Sat, 14 Dec 2019 22:21:45 +0000
Message-ID: <75668.rc357941584@nixpkgs.nixlore.dev>
In-Reply-To: <75668.patch.4522205507f7@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev> <75668.patch.4522205507f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#discussion_r357941584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anytree/default.nix b/pkgs/development/python-modules/anytree/default.nix
> @@ -1,26 +1,25 @@
> [...]
>  , graphviz
>  , fontconfig
>  }:
>  
>  buildPythonPackage rec {
>    pname = "anytree";
> -  version = "2.7.2";
> +  version = "2.7.3";

commit name is incorrect
