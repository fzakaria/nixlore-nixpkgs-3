From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuapl: 1.6 -> 1.7
Date: Tue, 21 Mar 2017 20:02:31 +0000
Message-ID: <24114.rc107260279@nixpkgs.nixlore.dev>
In-Reply-To: <24114.patch.6c54aafee6b1@nixpkgs.nixlore.dev>
References: <24114@nixpkgs.nixlore.dev> <24114.patch.6c54aafee6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24114#discussion_r107260279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnu-apl/default.nix b/pkgs/development/interpreters/gnu-apl/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://gnu/apl/apl-${version}.tar.gz";
> -    sha256 = "057zwzvvgcrrwsl52a27w86hgy31jqq6avqq629xj7yq90qah3ay";
> +    sha256 = "07xq8ddlmz8psvsmwr23gar108ri0lwmw0n6kpxcv8ypas1f5xlg";
>    };
>  
>    buildInputs = [ readline gettext ncurses ];

  "--disable-dependency-tracking" is added by default to configure.
