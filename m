From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viking: 1.7 -> 1.8
Date: Tue, 04 Feb 2020 20:08:14 +0000
Message-ID: <79188.rc374895500@nixpkgs.nixlore.dev>
In-Reply-To: <79188.rc374538161@nixpkgs.nixlore.dev>
References: <79188@nixpkgs.nixlore.dev> <79188.rc374538161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79188#discussion_r374895500
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/viking/default.nix b/pkgs/applications/misc/viking/default.nix
> @@ -1,24 +1,39 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/viking/viking/viking-${version}.tar.bz2";
> -    sha256 = "092q2dv0rcz12nh2js1z1ralib1553dmzy9pdrvz9nv2vf61wybw";
> +    sha256 = "1a0g0fbj4q5s9p8fv0mqvxws10q3naj81l72sz30vvqpbz6vqp45";
>    };
>  
> +  patches = [ ./0001-fix-build.patch ];

Fixed.
