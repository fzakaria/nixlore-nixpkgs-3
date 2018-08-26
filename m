From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 19:03:41 +0000
Message-ID: <45657.rc212835885@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835286@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835885
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -1,17 +1,27 @@
> [...]
>    name = "navit-${version}";
>    version = "0.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "navit-gps";
>      repo = "navit";
> -    rev = "v${version}";
> +    rev = version;

oh my bad!
