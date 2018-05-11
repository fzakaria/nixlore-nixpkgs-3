From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Fri, 11 May 2018 15:51:55 +0000
Message-ID: <40353.rc187656013@nixpkgs.nixlore.dev>
In-Reply-To: <40353.patch.fb7340d3e546@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev> <40353.patch.fb7340d3e546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#discussion_r187656013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +     inherit pname version;
> +     sha256 = "0w8hwcld67j6hqzjycbbqk6pvsjpg0a5si6fzzdhzdh7h55y6gd9";
> +   };
> +
> +  propagatedBuildInputs = [ ipaddress six simplejson ];
> +
> +  meta = with stdenv.lib; {
> +     description = "A mail parser for python 2 and 3";

wrong indentation
