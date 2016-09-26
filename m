From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxml++: add 3.0.0
Date: Mon, 26 Sep 2016 11:19:12 +0000
Message-ID: <18969.rc80454260@nixpkgs.nixlore.dev>
In-Reply-To: <18969.rc80432129@nixpkgs.nixlore.dev>
References: <18969@nixpkgs.nixlore.dev> <18969.rc80432129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18969#discussion_r80454260
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ libxml2 ];
> +
> +  meta = {
> +    homepage = http://libxmlplusplus.sourceforge.net/;
> +    description = "C++ wrapper for the libxml2 XML parser library, version 3";
> +    license = "LGPLv2+";
> +    maintainers = with stdenv.maintainers; [ ];

We should avoid adding new packages with zero maintainers. Maybe @Phreedom and @wkennington are also willing to take on maintainership of that package.
