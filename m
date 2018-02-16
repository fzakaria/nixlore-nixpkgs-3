From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Fri, 16 Feb 2018 11:18:32 +0000
Message-ID: <34980.rc168731308@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168731308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,20 +1,19 @@
> [...]
>    src = fetchurl {
> -    url = "https://launchpad.net/${pname}/${majorversion}/${majorversion}.${minorversion}/+download/${name}.tar.gz";
> -    sha256 = "1hagz8qk0v4ijfbcdq4z28bpgr2mkpr498z76i1vam2d50chmakl";
> +    url = "https://launchpad.net/${pname}/${majorversion}/${majorversion}.${minorversion}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "13ds5f4vvaq63hnrglficqjpgcfxhzpcbkxhj7gbp51qilh8gqqh";
>    };
>  
>    buildInputs = [ pytest ];

`checkInputs`?
