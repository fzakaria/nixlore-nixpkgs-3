From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ezdxf (Python package): init at 0.8.1
Date: Tue, 25 Apr 2017 12:29:59 +0000
Message-ID: <25192.rc113181384@nixpkgs.nixlore.dev>
In-Reply-To: <25192.rc113114636@nixpkgs.nixlore.dev>
References: <25192@nixpkgs.nixlore.dev> <25192.rc113114636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25192#discussion_r113181384
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6990,6 +6990,28 @@ in {
> [...]
> +    propagatedBuildInputs = [ self.pyparsing ];
> +
> +    meta = with pkgs.stdenv.lib; {
> +      description = "Python package to read and write DXF drawings (interface to the DXF file format)";
> +      homepage = https://github.com/mozman/ezdxf/;
> +      license = licenses.mit;
> +      platforms = platforms.unix;
> +    };

Yes
