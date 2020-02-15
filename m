From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Sat, 15 Feb 2020 12:57:00 +0000
Message-ID: <79452.rc379830036@nixpkgs.nixlore.dev>
In-Reply-To: <79452.rc379640988@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.rc379640988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379830036
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifconfig-parser/default.nix b/pkgs/development/python-modules/ifconfig-parser/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12n52zqwwc2k8si74qlgx2c33mc9glnkx23gn55k2zqdv892ylbc";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Unsophisticated python package for parsing raw output of ifconfig.";
> +    homepage = https://github.com/KnightWhoSayNi/ifconfig-parser;

Is that the convention? I mostly followed the example of other phython packages and they didn't have these quotes in the homepage URL.
