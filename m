From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 06:44:55 +0000
Message-ID: <40606.rc188852849@nixpkgs.nixlore.dev>
In-Reply-To: <40606.patch.5a3ccf19c4cc@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev> <40606.patch.5a3ccf19c4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#discussion_r188852849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdecimal/default.nix b/pkgs/development/python-modules/cdecimal/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "d737cbe43ed1f6ad9874fb86c3db1e9bbe20c0c750868fde5be3f379ade83d8b";
> +  };
> +  nativeBuildInputs = [ pkgconfig ];
> +  meta = with stdenv.lib; {
> +    description = "A fast drop-in replacement for decimal.py.";
> +    homepage    = http://www.bytereef.org/mpdecimal/;
> +    license     = licenses.bsd2;
> +    platforms   = platforms.all;

Drop this line.
