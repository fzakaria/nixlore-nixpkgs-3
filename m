From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgsh-unstable: Init at 2017-02-05
Date: Sat, 11 Feb 2017 19:15:10 +0000
Message-ID: <22657.rc100674643@nixpkgs.nixlore.dev>
In-Reply-To: <22657.patch.f94f863d911b@nixpkgs.nixlore.dev>
References: <22657@nixpkgs.nixlore.dev> <22657.patch.f94f863d911b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22657#discussion_r100674643
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "dspinellis";
> +    repo = "dgsh";
> +    rev = "bc4fc2e8009c069ee4df5140c32a2fc15d0acdec";
> +    sha256 = "0k3hmnarz56wphw45mabn5zcc427l5p77jldh1qqy89pxqy1wnql";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake pkgconfig libtool check

I wonder what `rsync` is used for during the build?
