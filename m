From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Fri, 01 Nov 2019 22:17:16 +0000
Message-ID: <72125.rc341769513@nixpkgs.nixlore.dev>
In-Reply-To: <72125.patch.03941c1e6732@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev> <72125.patch.03941c1e6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#discussion_r341769513
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
>      description = "System service to manage, install and generate color profiles to accurately color manage input and output devices";
>      homepage = https://www.freedesktop.org/software/colord/;
>      license = licenses.lgpl2Plus;
> -    maintainers = [ maintainers.marcweber ];

maybe should be called `teams` instead?
